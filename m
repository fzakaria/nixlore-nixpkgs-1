From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: update patch to fix aarch64-darwin build
Date: Tue, 20 Aug 2024 10:57:23 +0000
Message-ID: <335479.c2298572695@nixpkgs.nixlore.dev>
In-Reply-To: <335479@nixpkgs.nixlore.dev>
References: <335479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335479#issuecomment-2298572695
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse could you please take a look here? This essentially brings in a new patch from FreeBSD, so openssh_hpn and its variants build on aarch64-darwin
