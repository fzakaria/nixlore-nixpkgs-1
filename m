From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 13:22:08 +0000
Message-ID: <340088.r2286260893@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#pullrequestreview-2286260893
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

??? This would literally break nix

https://github.com/NixOS/nixpkgs/blob/31247792c61e44f71eb67ce0584a49bab177f869/pkgs/tools/package-management/nix/common.nix#L79

https://github.com/NixOS/nixpkgs/blob/31247792c61e44f71eb67ce0584a49bab177f869/pkgs/tools/package-management/nix/common.nix#L156-L158
