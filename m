From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: propagate desktop file & set `mainProgram` for studio version
Date: Mon, 06 May 2024 10:29:02 +0000
Message-ID: <309514.rc1590817400@nixpkgs.nixlore.dev>
In-Reply-To: <309514.patch.1f2178f64862@nixpkgs.nixlore.dev>
References: <309514@nixpkgs.nixlore.dev> <309514.patch.1f2178f64862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309514#discussion_r1590817400
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -165,8 +167,8 @@ let
>            name = "davinci-resolve";

Shouldn't this be `name = pname;` (in case someone installs both versions as the icon comment alludes to)?
