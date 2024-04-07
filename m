From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sun, 07 Apr 2024 16:44:05 +0000
Message-ID: <302057.c2041526017@nixpkgs.nixlore.dev>
In-Reply-To: <302057@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#issuecomment-2041526017
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided on going with patching out support for RISC-V architectures for the time being so that we don't need to wait for capstone 5, as done in https://github.com/NixOS/nixpkgs/pull/222046.
