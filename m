From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Sat, 27 Jul 2024 14:28:04 +0000
Message-ID: <318034.c2254164049@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2254164049
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well @tomberek, I have your answer to that https://github.com/NixOS/nixpkgs/pull/318034/files#diff-145f2d578ddec955b3b15a9c780b174bceb9959f496e404185bb2dd63506af6dR16

We need to set the cache or it just doesn't build. Probably could make it a static path inside the build top.
