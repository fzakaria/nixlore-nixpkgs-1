From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube-viewer: init at 1.8.6
Date: Thu, 12 Sep 2024 23:44:48 +0000
Message-ID: <286986.c2347419670@nixpkgs.nixlore.dev>
In-Reply-To: <286986@nixpkgs.nixlore.dev>
References: <286986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286986#issuecomment-2347419670
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/286986#issuecomment-1933161680
> but it would be nice to have youtube-dl as runtime dependency as it's required to base functionality of this application.

I added `youtube-dl` package to `buildInputs`, because of his comment.
