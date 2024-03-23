From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgterm: init at 1.7b2
Date: Sat, 23 Mar 2024 21:49:56 +0000
Message-ID: <298167.rc1536697353@nixpkgs.nixlore.dev>
In-Reply-To: <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
References: <298167@nixpkgs.nixlore.dev> <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298167#discussion_r1536697353
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgterm/package.nix b/pkgs/by-name/cg/cgterm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cg-term";
> +  version = "1.7b2";
> +
> +  src = fetchFromGitHub {
> +    owner = "MagerValp";
> +    repo = "CGTerm";
> +    rev = finalAttrs.version;

```suggestion
    rev = "01e35d64c29bccee52211b0afc66035a10e4792a"; # no tags
```
1.7b2 is from commit message "Imported 1.7b2".
