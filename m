From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc-14 for cross due to broken symlink
Date: Wed, 12 Mar 2025 01:56:41 +0000
Message-ID: <383914.c2716177272@nixpkgs.nixlore.dev>
In-Reply-To: <383914@nixpkgs.nixlore.dev>
References: <383914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383914#issuecomment-2716177272
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I don't think that platform definition is in any way sane. You're basically trying to build an x86-to-x86 cross GCC, which is definitely not a good idea. If you just need a cross Rust, and don't need anything else, just grab it from rust-overlay or fenix or something.
