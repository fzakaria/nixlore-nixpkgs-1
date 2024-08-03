From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensa: init at 20230905
Date: Sat, 03 Aug 2024 09:29:22 +0000
Message-ID: <331953.c2266653003@nixpkgs.nixlore.dev>
In-Reply-To: <331953@nixpkgs.nixlore.dev>
References: <331953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331953#issuecomment-2266653003
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status:
```
open-sa>   Determining projects to restore...
open-sa> /nix/store/qfizflrvsv7fwhq72w5yp55ar4k8a1aw-dotnet-sdk-6.0.424/sdk/6.0.424/NuGet.targets(132,5): error : Access to the path '/nix/store/vbn15jnyn87bmbnp2xdh6kmar69s3rjc-source/OpenRA.Server/obj' is denied. [/nix/store/vbn15jnyn87bmbnp2xdh6kmar69s3rjc-source/OpenRA.sln]
open-sa> /nix/store/qfizflrvsv7fwhq72w5yp55ar4k8a1aw-dotnet-sdk-6.0.424/sdk/6.0.424/NuGet.targets(132,5): error :   Permission denied [/nix/store/vbn15jnyn87bmbnp2xdh6kmar69s3rjc-source/OpenRA.sln]
open-sa> Build FAILED.
open-sa> /nix/store/qfizflrvsv7fwhq72w5yp55ar4k8a1aw-dotnet-sdk-6.0.424/sdk/6.0.424/NuGet.targets(132,5): error : Access to the path '/nix/store/vbn15jnyn87bmbnp2xdh6kmar69s3rjc-source/OpenRA.Server/obj' is denied. [/nix/store/vbn15jnyn87bmbnp2xdh6kmar69s3rjc-source/OpenRA.sln]
open-sa> /nix/store/qfizflrvsv7fwhq72w5yp55ar4k8a1aw-dotnet-sdk-6.0.424/sdk/6.0.424/NuGet.targets(132,5): error :   Permission denied [/nix/store/vbn15jnyn87bmbnp2xdh6kmar69s3rjc-source/OpenRA.sln]
