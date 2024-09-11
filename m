From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Wed, 11 Sep 2024 08:11:13 +0000
Message-ID: <341087.c2342956024@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2342956024
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's what you think then I'll try to get a flag for --enable-all done, however I don't think any bootloader in nixpkgs does that.
If an end user in the future does `boot.loader.limine.enable = true;` on their x86_64 machine, I don't think they want to have executables for loongarch64 lying around.

I would also like to get all limine deps using nix instead of downloading the prepackaged tarball but idk how it will go as I'm usually short on time now
