From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] extempore: init v0.8.9
Date: Sun, 26 Jan 2025 22:02:11 +0000
Message-ID: <373998.r2574403653@nixpkgs.nixlore.dev>
In-Reply-To: <373998@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998#pullrequestreview-2574403653
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few nitpicks, also we really shouldn't ever package LLVM inside a package like this. It looks like it should work with `llvmPackages` we have in nixpkgs.
