From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Sun, 27 Jul 2025 08:38:24 +0000
Message-ID: <409005.c3124234648@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3124234648
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to fix 3D acceleration with hardening enabled. See #428689.
