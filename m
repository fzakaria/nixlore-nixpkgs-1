From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-go: init at 0.10.6
Date: Mon, 27 Jan 2025 07:01:26 +0000
Message-ID: <373125.rc1930057544@nixpkgs.nixlore.dev>
In-Reply-To: <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
References: <373125@nixpkgs.nixlore.dev> <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373125#discussion_r1930057544
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-ZzIEKyLhHwYEWBfi6fHlCbkEImetEaRewbsHQEduB5Y=";
> +  };
> +
> +  vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
> +
> +  doCheck = false;
> +

```suggestion

```
Have you tried adding `versionCheckHook` ?
