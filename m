From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.vulkan-loader
Date: Sat, 17 May 2025 20:12:00 +0000
Message-ID: <408066.c2888565628@nixpkgs.nixlore.dev>
In-Reply-To: <408066@nixpkgs.nixlore.dev>
References: <408066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408066#issuecomment-2888565628
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working as intended. The vulkan loader must be a shared library. Static builds are expressly unsupported by upstream.
