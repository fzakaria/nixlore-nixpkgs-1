From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: add ST-Link udev rules
Date: Mon, 29 Jun 2026 02:19:32 +0000
Message-ID: <371538.r4588561970@nixpkgs.nixlore.dev>
In-Reply-To: <371538@nixpkgs.nixlore.dev>
References: <371538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371538#pullrequestreview-4588561970
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> It's identical to the one you already approved except with the RL entry and the modules-list entry

Just showing my due diligence, this isn't technically true:

```diff
 +    owner = lib.mkOption {
 +      type = lib.types.str;
 +      default = "root";
-+      example = "nobody";
 +      description = "Owner of ST-Link devices";
 +    };
 +    group = lib.mkOption {
 +      type = lib.types.str;
 +      default = "plugdev";
-+      example = "nobody";
 +      description = "Group of ST-Link devices";
 +    };
 +    mode = lib.mkOption {
```

but that's still fine 👍

Reviewed-by: shelvacu <shelvacu@users.noreply.github.com>
