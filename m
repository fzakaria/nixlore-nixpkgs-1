From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-http-antispam: init at 0.3.0
Date: Thu, 20 Mar 2025 16:42:45 +0000
Message-ID: <391313.rc2006054071@nixpkgs.nixlore.dev>
In-Reply-To: <391313.patch.95d96e1d7b24@nixpkgs.nixlore.dev>
References: <391313@nixpkgs.nixlore.dev> <391313.patch.95d96e1d7b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391313#discussion_r2006054071
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "maunium";
> +    repo = "synapse-http-antispam";
> +    rev = "v${version}";
> +    sha256 = "sha256-b/s4hB9KsI07B+4NsDlOq2maQEl7UXj11QBN39I1REs=";

```suggestion
    tag = "v${version}";
    hash = "sha256-b/s4hB9KsI07B+4NsDlOq2maQEl7UXj11QBN39I1REs=";
```
