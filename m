From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undertime: init at 4.0.0
Date: Fri, 07 Jun 2024 17:15:19 +0000
Message-ID: <315148.rc1631491480@nixpkgs.nixlore.dev>
In-Reply-To: <315148.rc1630088074@nixpkgs.nixlore.dev>
References: <315148@nixpkgs.nixlore.dev> <315148.rc1630088074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315148#discussion_r1631491480
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertime/package.nix b/pkgs/by-name/un/undertime/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "undertime";
> +  version = "4.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "anarcat";
> +    repo = pname;

I don't necessarily agree with the necessity of it, but this is the second time I've been told this, so I'll go ahead and capitulate. ;)
