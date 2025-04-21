From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 01:27:49 +0000
Message-ID: <400403.rc2051860216@nixpkgs.nixlore.dev>
In-Reply-To: <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev> <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#discussion_r2051860216
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "cortex-command-community-project";
> +  version = "6.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cortex-command-community";
> +    repo = "Cortex-Command-Community-Project";
> +    rev = "v${version}";
> +    sha256 = "sha256-srbV6Nh+ecyV0dkY835vhzpMSzmnvANym453L72cmGI=";

```suggestion
    hash = "sha256-srbV6Nh+ecyV0dkY835vhzpMSzmnvANym453L72cmGI=";
```
The `sha256` [hash attribute](https://wiki.nixos.org/wiki/Nix_Hash) in fixed-output derivations has been replaced by the new `hash` attribute, which encourages the use of [SRI hashes](https://www.w3.org/TR/SRI/).
