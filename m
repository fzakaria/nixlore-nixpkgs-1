From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Expose the unpatched kernel
Date: Thu, 25 Apr 2024 14:45:39 +0000
Message-ID: <299736.c2077404570@nixpkgs.nixlore.dev>
In-Reply-To: <299736@nixpkgs.nixlore.dev>
References: <299736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299736#issuecomment-2077404570
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider fixing this by improving the laziness within the kernel expression:
- #306790
