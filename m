From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just-lsp: init at 0.2.0
Date: Sat, 19 Apr 2025 12:36:39 +0000
Message-ID: <400009.rc2051467759@nixpkgs.nixlore.dev>
In-Reply-To: <400009.rc2051464907@nixpkgs.nixlore.dev>
References: <400009@nixpkgs.nixlore.dev> <400009.rc2051464907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400009#discussion_r2051467759
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-k8wb2A5f9LaE2mt/E+XugaWYuR9xFsWBhPw9guuYjbU=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-qPMtYaCvSAnLXrLX20QKbgXo9L1HYxJW4uZIzXhpD/A=";
> +
> +  doCheck = false;

I think, I left this line by mistake, when I based this on another package basically.
