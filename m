From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Sat, 01 Jun 2024 18:38:18 +0000
Message-ID: <288691.c2143544051@nixpkgs.nixlore.dev>
In-Reply-To: <288691@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#issuecomment-2143544051
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy
Rebased; still, it's WIP, but `scheme-langserver` compiles, and you can try it out, though make sure you're at the root of an Akku project. I think this PR is at a point where code style/quality comments would be greatly appreciated. Also, it appears that merging the metadata was completely unnecessary, but maybe some analysis tool that cares about it comes along :/
