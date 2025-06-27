From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Fri, 27 Jun 2025 14:00:08 +0000
Message-ID: <420528.c3013186492@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3013186492
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the sandbox disabled:

```
       > ERROR: Cannot export project with preset "build" due to configuration errors:
       > No export template found at the expected path:
       > /private/tmp/nix-build-godot-template-4.4.1-stable-export.drv-0/tmp.XL56iSyJXo/Library/Application Support/Godot/export_templates/4.4.1.stable/macos.zip
       > Cannot export for universal or arm64 if ETC2 ASTC texture format is disabled. Enable it in the Project Settings (Rendering > Textures > VRAM Compression > Import ETC2 ASTC).
```

So we need to figure out how to build a `macos.zip`, or get the editor to use the binary directly.
