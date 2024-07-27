From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: make bpfSupport optional
Date: Sat, 27 Jul 2024 19:40:18 +0000
Message-ID: <330488.c2254236697@nixpkgs.nixlore.dev>
In-Reply-To: <330488@nixpkgs.nixlore.dev>
References: <330488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330488#issuecomment-2254236697
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can use stdenv instead of clangStdenv with `bpfSupport` set to false.
