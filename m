From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 02:47:00 +0000
Message-ID: <330303.c2253719953@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2253719953
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pcasaretto/ImHex/commit/a1bc0806b6b46bc0c240f73f17c38be257ba1d97
resulted in:

```
-- fixup_bundle                                                                                                                                       
--   app='/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app'                                                                         
--   libs='/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins/builtin.hexplug;/nix/store/dg3d5zx6flr60xzy5s3mkp
i04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins/decompress.hexplug;/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Content
s/MacOS/plugins/diffing.hexplug;/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins/disassembler.hexplug;/nix/st
ore/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins/hashes.hexplug;/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.
35.4/imhex.app/Contents/MacOS/plugins/script_loader.hexplug;/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins/
visualizers.hexplug;/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins/yara_rules.hexplug'                     
--   dirs='/var/empty/local/lib;/lib;/var/empty/lib;/nix/store/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/MacOS/plugins;/nix/sto
re/dg3d5zx6flr60xzy5s3mkpi04pwadjh5-imhex-1.35.4/imhex.app/Contents/Frameworks'                                                                       
--   ignoreItems='/var/empty/lib/libSystem.B.dylib'                                                                                                   
-- fixup_bundle: preparing...                                                                                                                         
--                                                                                                                                                    
warning: cannot resolve item '/usr/lib/libSystem.B.dylib'                                                                                             
                                                                                                                                                      
  possible problems:                                                                                                                                  
    need more directories?                                                                                                                            
    need to use InstallRequiredSystemLibraries?                                                                                                       
    run in install tree instead of build tree?
```
