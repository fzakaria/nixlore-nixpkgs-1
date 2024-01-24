From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Wed, 24 Jan 2024 15:06:30 +0000
Message-ID: <282286.c1908319585@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1908319585
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Released 3.7.1, it should now have fixed the issues! Please make blake.cr a regular shard again. At compile time it only requires a C compiler to be available for blake3c. It should also build the correct target for aarch64 automatically
