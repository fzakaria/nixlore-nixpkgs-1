From: "versality" <versality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keylight-cli: init at 1.0.0
Date: Sun, 19 Jan 2025 08:59:37 +0000
Message-ID: <371935.rc1921504860@nixpkgs.nixlore.dev>
In-Reply-To: <371935.rc1919421472@nixpkgs.nixlore.dev>
References: <371935@nixpkgs.nixlore.dev> <371935.rc1919421472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371935#discussion_r1921504860
X-GitHub-Login: versality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keylight-cli/package.nix b/pkgs/by-name/ke/keylight-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "keylight-cli";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "versality";
> +    repo = "keylight-cli";
> +    rev = "46ff8472f9544e16eea822bf274acf4a5cbedbe8";

> I just realised that the `rev` field in [fetchFromGithub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub) can be a git tag, like `"v${version}"`, in this case.

Thanks for the suggestion! The upstream repo doesn't use tags yet, but I'll consider adding them in the future. For now, the git hash should work fine for pinning the version.
