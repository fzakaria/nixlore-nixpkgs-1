From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: disable wasm32 if some gcc options are set
Date: Sun, 09 Jun 2024 06:57:39 +0000
Message-ID: <318447.c2156355648@nixpkgs.nixlore.dev>
In-Reply-To: <318447@nixpkgs.nixlore.dev>
References: <318447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318447#issuecomment-2156355648
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I looked right, out of the four main platforms only aarch64-darwin is rebuilt and this fixes the build there for me.
