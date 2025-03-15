From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: prusa-slicer 2.9.0 -> 2.9.1
Date: Sat, 15 Mar 2025 18:11:19 +0000
Message-ID: <389178.c2726904818@nixpkgs.nixlore.dev>
In-Reply-To: <389178@nixpkgs.nixlore.dev>
References: <389178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389178#issuecomment-2726904818
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prusa-slicer now depends on z3solver, and wants it to be built with cmake, which makes this dependent on https://github.com/NixOS/nixpkgs/issues/105358
