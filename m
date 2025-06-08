From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Sun, 08 Jun 2025 17:39:40 +0000
Message-ID: <414760.rc2134782370@nixpkgs.nixlore.dev>
In-Reply-To: <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2134782370
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  inherit version;
> +  inherit pname;
> +
> +  src = fetchFromGitHub {
> +    owner = "Neurofibromin";
> +    repo = "mfaomp";
> +    rev = "v${version}";
> +    hash = "sha256-nh7prQzqPbRQUYzJUZ4cAILdn2ElRdEkiRXyJdrtf9A=";

```
error: hash mismatch in fixed-output derivation '/nix/store/573n7ka0176l96wv8b7324qsap0k21vd-source.drv':
         specified: sha256-nh7prQzqPbRQUYzJUZ4cAILdn2ElRdEkiRXyJdrtf9A=
            got:    sha256-fNk7d3DfpVNmpI6t7BV0RO+ic9BPDlKtjAPN5ZP3P4E=
```
