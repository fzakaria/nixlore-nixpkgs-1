From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Tue, 26 Mar 2024 02:13:53 +0000
Message-ID: <298042.rc1538500151@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1538500151
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -0,0 +1,218 @@
> [...]
> +    description = "Privacy-oriented browser for Desktop and Laptop computers";
> +    changelog = "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#" + replaceStrings [ "." ] [ "" ] version;
> +    longDescription = ''
> +      Brave browser blocks the ads and trackers that slow you down,
> +      chew up your bandwidth, and invade your privacy. Brave lets you
> +      contribute to your favorite creators automatically.
> +    '';
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
