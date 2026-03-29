From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 29 Mar 2026 20:38:18 +0000
Message-ID: <333546.rc3006741407@nixpkgs.nixlore.dev>
In-Reply-To: <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3006741407
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,365 @@
> [...]
> +      CFBundleDevelopmentRegion = "en";
> +      CFBundleExecutable = "Stats";
> +      CFBundleIdentifier = "eu.exelban.Stats";
> +      CFBundleInfoDictionaryVersion = "6.0";
> +      CFBundleName = "Stats";
> +      CFBundlePackageType = "APPL";
> +      CFBundleShortVersionString = version;
> +      CFBundleVersion = "778";

```suggestion
      # CFBundleVersion is extracted from upstream's Info.plist at build time
```
