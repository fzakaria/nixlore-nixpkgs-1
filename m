From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use 1.82.0 binary to bootstrap rustc 1.82.0
Date: Sat, 26 Oct 2024 10:07:34 +0000
Message-ID: <351028.c2439472874@nixpkgs.nixlore.dev>
In-Reply-To: <351028@nixpkgs.nixlore.dev>
References: <351028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2439472874
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if upstream now ensures that each version can build itself, then I propose to change the bootstrap accordingly. I have updated the PR to do so.
