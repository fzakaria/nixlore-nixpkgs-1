From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flottbot: init at 0.13.0
Date: Tue, 20 Feb 2024 11:27:15 +0000
Message-ID: <290084.rc1495662837@nixpkgs.nixlore.dev>
In-Reply-To: <290084.rc1495337039@nixpkgs.nixlore.dev>
References: <290084@nixpkgs.nixlore.dev> <290084.rc1495337039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290084#discussion_r1495662837
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flottbot/package.nix b/pkgs/by-name/fl/flottbot/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "flottbot";
> +  version = "0.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "target";
> +    repo = pname;

Didn't know about this, thanks!
