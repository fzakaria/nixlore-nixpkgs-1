From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-go: init at 0.10.6
Date: Fri, 31 Jan 2025 13:34:00 +0000
Message-ID: <373125.rc1937330766@nixpkgs.nixlore.dev>
In-Reply-To: <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
References: <373125@nixpkgs.nixlore.dev> <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373125#discussion_r1937330766
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "trojan-go";
> +    tag = "v${version}";
> +    hash = "sha256-ZzIEKyLhHwYEWBfi6fHlCbkEImetEaRewbsHQEduB5Y=";
> +  };
> +
> +  vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
> +
> +  nativeCheckInputs = [ versionCheckHook ];

I did add it @GaetanLepage
