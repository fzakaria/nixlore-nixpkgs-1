From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Fri, 04 Jul 2025 23:51:50 +0000
Message-ID: <421740.c3037437739@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3037437739
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed merge conflict with [04de8eaaf87e15286fc6d844f823eac17c705255](https://github.com/NixOS/nixpkgs/commit/04de8eaaf87e15286fc6d844f823eac17c705255#diff-72e6ae76aa3ccde8821095282c59f28ce91259a95cfd03b32a35ad2f0d6fffc1L94-R94) and 2253811f9e6e

Also in that commit there's another [libxml2 overrideAttrs](https://github.com/NixOS/nixpkgs/commit/04de8eaaf87e15286fc6d844f823eac17c705255#diff-6362a1c98cff5935685ff54b131a2a74bca93b557ac7c35a0f19b00477759401R40-R47)

~~I haven't tested if the patch builds with the older libxml2 too yet~~ Done
