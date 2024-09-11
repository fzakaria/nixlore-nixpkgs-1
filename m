From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awakened-poe-trade: init at 3.25.102
Date: Wed, 11 Sep 2024 22:13:10 +0000
Message-ID: <341252.rc1755743101@nixpkgs.nixlore.dev>
In-Reply-To: <341252.rc1755721358@nixpkgs.nixlore.dev>
References: <341252@nixpkgs.nixlore.dev> <341252.rc1755721358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341252#discussion_r1755743101
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    }"
> +  '';
> +
> +  meta = {
> +    description = "Path of Exile trading app for price checking";
> +    homepage = "https://github.com/SnosMe/awakened-poe-trade";
> +    changelog = "https://github.com/SnosMe/awakened-poe-trade/releases/tag/v${version}";
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];

Side-note: should I ignore this warning?
```
❯ ./result/bin/awakened-poe-trade
hook_thread_proc [101]: Could not set thread priority 49 for thread 0x7F0BBEC7F6C0!
load_input_helper [1827]: XkbGetKeyboard failed to locate a valid keyboard!
APPIMAGE env is not defined, current application is not an AppImage
```
