From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix native compilaton on Darwin
Date: Thu, 12 Dec 2024 06:22:49 +0000
Message-ID: <361752.c2537916509@nixpkgs.nixlore.dev>
In-Reply-To: <361752@nixpkgs.nixlore.dev>
References: <361752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361752#issuecomment-2537916509
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haze I failed to see the path this PR added in your picture.

```console
nix-repl> "${pkgs.apple-sdk.sdkroot}/usr/lib"
"/nix/store/hash-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/lib"
```

Please note that this PR has not reached both `nixos-24.11` and `nixos-unstable` channels.  You can check the progress here:
- `nixos-unstable`: https://nixpk.gs/pr-tracker.html?pr=361752
- `nixos-24.11`: https://nixpk.gs/pr-tracker.html?pr=361824

To apply this fix right now, one way is to use the [emacs-overlay](https://github.com/nix-community/emacs-overlay).
