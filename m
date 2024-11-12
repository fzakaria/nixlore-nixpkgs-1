From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 12 Nov 2024 07:10:39 +0000
Message-ID: <306767.c2469760322@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2469760322
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I saw in the matrix conversation, even the use of patchelf on proprietary binaries is probably illegal

I am not a lawyer, but since the only thing that patchelf modifies is the path to the linker and RPATH (i.e. it doesn't touch any copyrighted portions of the binary), it seems unlikely to ever be considered modification of a copyrighted work in the first place.
