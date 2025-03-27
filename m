From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Thu, 27 Mar 2025 22:23:06 +0000
Message-ID: <386645.rc2017670931@nixpkgs.nixlore.dev>
In-Reply-To: <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2017670931
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    leaveDotGit = true;
> +  };
> +
> +  projectFile = "MinEdLauncher.sln";
> +  nugetDeps = ./deps.json;
> +  buildInputs = [
> +    git

Same as above? What does this need git for? Its not mentioned in the upstream README at all within the "Building" section.
