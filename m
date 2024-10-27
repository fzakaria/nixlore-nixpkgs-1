From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbocase: init at 1.8.0
Date: Sun, 27 Oct 2024 15:30:09 +0000
Message-ID: <347257.rc1818124836@nixpkgs.nixlore.dev>
In-Reply-To: <347257.patch.94108610fd8a@nixpkgs.nixlore.dev>
References: <347257@nixpkgs.nixlore.dev> <347257.patch.94108610fd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347257#discussion_r1818124836
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbocase/package.nix b/pkgs/by-name/tu/turbocase/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "turbocase";
> +  version = "1.8.0";
> +  pyproject = true;
> +
> +  src = fetchgit {

Use fetchFromGitea with domain = codeberg instead.
