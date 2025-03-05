From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kvmfr: No longer compiles with kernel 6.13 due to MODULE_IMPORT_NS change
Date: Wed, 05 Mar 2025 04:36:59 +0000
Message-ID: <379503.c2699792253@nixpkgs.nixlore.dev>
In-Reply-To: <379503@nixpkgs.nixlore.dev>
References: <379503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379503#issuecomment-2699792253
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now fixed in upstream master, with a check for older kernels: https://github.com/gnif/LookingGlass/pull/1149
