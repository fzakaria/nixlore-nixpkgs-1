From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-calculator: init at 0-unstable-2024-09-07
Date: Tue, 24 Dec 2024 05:15:34 +0000
Message-ID: <340725.rc1896400223@nixpkgs.nixlore.dev>
In-Reply-To: <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
References: <340725@nixpkgs.nixlore.dev> <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340725#discussion_r1896400223
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-calculator/package.nix b/pkgs/by-name/co/cosmic-calculator/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      "d3d12-0.19.0" = "sha256-usrxQXWLGJDjmIdw1LBXtBvX+CchZDvE8fHC0LjvhD4=";
> +      "glyphon-0.5.0" = "sha256-j1HrbEpUBqazWqNfJhpyjWuxYAxkvbXzRKeSouUoPWg=";
> +      "smithay-clipboard-0.8.0" = "sha256-4InFXm0ahrqFrtNLeqIuE3yeOpxKZJZx+Bc0yQDtv34=";
> +      "softbuffer-0.4.1" = "sha256-a0bUFz6O8CWRweNt/OxTvflnPYwO5nm6vsyc/WcXyNg=";
> +      "taffy-0.3.11" = "sha256-SCx9GEIJjWdoNVyq+RZAGn0N71qraKZxf9ZWhvyzLaI=";
> +      "winit-0.29.10" = "sha256-ScTII2AzK3SC8MVeASZ9jhVWsEaGrSQ2BnApTxgfxK4=";
> +    };
> +  };

It would be better to set `useFetchCargoVendor = true` instead of vendoring the `Cargo.lock`.
