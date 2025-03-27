From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Thu, 27 Mar 2025 22:21:47 +0000
Message-ID: <386645.rc2017669918@nixpkgs.nixlore.dev>
In-Reply-To: <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.patch.8c09d46a1182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2017669918
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "rfvgyhn";
> +    repo = "min-ed-launcher";
> +    tag = "v${version}";
> +    hash = "sha256-p970rsDyqXBbxo18q/ocNRkBKBq2CwJA3tAfDicrTOE=";
> +
> +    leaveDotGit = true;

Does this need .git to run? Looking at the upstream repo i wouldnt know why it would.

If not, please dont make it keep the .git without reason.
