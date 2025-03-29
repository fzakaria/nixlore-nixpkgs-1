From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Sat, 29 Mar 2025 19:01:53 +0000
Message-ID: <389945.c2764111820@nixpkgs.nixlore.dev>
In-Reply-To: <389945@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#issuecomment-2764111820
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I temporarily put this in the `Draft` state because I was not fully satisfied with the quality and wanted to do some improvements later. So today I did the following:  
- Pinned `meta.changelogs` to the release version  
- Entirely patched out the non-extension-related Update UI  
- Shows the actual version and branch instead of `dev`  
- Updated to pnpm 10  
- Fixed `nix-update-script`
