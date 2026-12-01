From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-mcp: init at 0.7.1
Date: Tue, 01 Dec 2026 13:37:31 +0000
Message-ID: <596104.rc4754938817@nixpkgs.nixlore.dev>
In-Reply-To: <596104.rc4754871115@nixpkgs.nixlore.dev>
References: <596104@nixpkgs.nixlore.dev> <596104.rc4754871115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596104#discussion_r4754938817
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201133731.nHJ6HVMQwYmPvgGTwSuXMtKwzm6bgFV2p8Uo5C1vizU@z>

> diff --git a/pkgs/by-name/pa/paperlessMCP/package.nix b/pkgs/by-name/pa/paperlessMCP/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "barryw";
> +    repo = "PaperlessMCP";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-16r4TB61hrRVQNl6XtPoz72SfBgVo2YRL+9q580Gd7Y=";
> +  };
> +
> +  doCheck = true;
> +  # The `version Checkbook` is in this case not possible, because `paperlessMCP` has no cli

done
