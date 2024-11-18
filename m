From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Mon, 18 Nov 2024 10:01:51 +0000
Message-ID: <353392.rc1846221875@nixpkgs.nixlore.dev>
In-Reply-To: <353392.patch.e0f9d1953abf@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.patch.e0f9d1953abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1846221875
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/usb-protocol/default.nix b/pkgs/development/python-modules/usb-protocol/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "usb_protocol"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/greatscottgadgets/python-usb-protocol/releases/tag/${version}";
> +    description = "Python library providing utilities, data structures, constants, parsers, and tools for working with the USB protocol.";

```suggestion
    description = "Python library providing utilities, data structures, constants, parsers, and tools for working with the USB protocol";
```
