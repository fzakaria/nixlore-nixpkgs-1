From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-go: init at 0.10.6
Date: Mon, 27 Jan 2025 07:00:39 +0000
Message-ID: <373125.rc1930056983@nixpkgs.nixlore.dev>
In-Reply-To: <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
References: <373125@nixpkgs.nixlore.dev> <373125.patch.403aa2e8dfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373125#discussion_r1930056983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "trojan-go";
> +    tag = "v${version}";
> +    hash = "sha256-ZzIEKyLhHwYEWBfi6fHlCbkEImetEaRewbsHQEduB5Y=";
> +  };
> +
> +  vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
> +
> +  doCheck = false;

```suggestion
  # Insert reason for disabling the tests
  doCheck = false;
```
Are there no tests ? Are they broken ?
