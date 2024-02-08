From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube-viewer: init at 1.8.6
Date: Thu, 08 Feb 2024 00:23:04 +0000
Message-ID: <286986.c1933161680@nixpkgs.nixlore.dev>
In-Reply-To: <286986@nixpkgs.nixlore.dev>
References: <286986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286986#issuecomment-1933161680
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haruki7049 not `mpv` as user may have different media player, but it would be nice to have `youtube-dl` as runtime dependency as it's required to base functionality of this application.

edit: include youtube-dl as dependency -> [makeWrapper](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper)
