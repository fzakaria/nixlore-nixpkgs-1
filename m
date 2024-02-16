From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: use callPackages
Date: Fri, 16 Feb 2024 16:48:26 +0000
Message-ID: <289260.c1948867315@nixpkgs.nixlore.dev>
In-Reply-To: <289260@nixpkgs.nixlore.dev>
References: <289260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289260#issuecomment-1948867315
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks overrides because they apply to the `callPackages`, not the secondary `callPackage` calls.

I will have to rethink the design.
