From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Sun, 20 Jul 2025 19:16:45 +0000
Message-ID: <409005.c3094717845@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3094717845
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I patched the path for libGL in postPatch with hardening, but virtualbox still breaks.

If I understand correctly, you confirmed my observation I had documented [here](https://github.com/NixOS/nixpkgs/pull/409005/files#r2155342492).
