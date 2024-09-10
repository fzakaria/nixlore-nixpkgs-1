From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] see-cat: init at 0.8.1
Date: Tue, 10 Sep 2024 07:37:10 +0000
Message-ID: <340941.rc1751424038@nixpkgs.nixlore.dev>
In-Reply-To: <340941.rc1751415192@nixpkgs.nixlore.dev>
References: <340941@nixpkgs.nixlore.dev> <340941.rc1751415192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340941#discussion_r1751424038
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "see";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "guilhermeprokisch";
> +    repo = pname;

Should `pname` become `see-cat` ?
