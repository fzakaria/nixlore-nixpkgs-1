From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Sun, 03 Dec 2023 19:10:25 +0000
Message-ID: <269750.c1837571481@nixpkgs.nixlore.dev>
In-Reply-To: <269750@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#issuecomment-1837571481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It will then be possible for people to choose whether they want to use the GUI, CLI, or auto expander daemon packages in any combination, with the daemon always being included.

It would be nicer if this would be one package with different outputs but due to different go.mod files which is rather unusual, this doesn't work.
