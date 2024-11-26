From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zip: fix build with GCC 14
Date: Tue, 26 Nov 2024 18:09:03 +0000
Message-ID: <359020.r2462360706@nixpkgs.nixlore.dev>
In-Reply-To: <359020@nixpkgs.nixlore.dev>
References: <359020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359020#pullrequestreview-2462360706
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds on `aarch64-linux` and `aarch64-darwin`. Thanks for getting to the root of this! Much happier with this than pinning the compiler.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
