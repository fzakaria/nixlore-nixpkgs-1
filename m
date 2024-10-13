From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgbm should be impure
Date: Sun, 13 Oct 2024 03:53:51 +0000
Message-ID: <269419.c2408809115@nixpkgs.nixlore.dev>
In-Reply-To: <269419@nixpkgs.nixlore.dev>
References: <269419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269419#issuecomment-2408809115
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ground work as been laid by @K900 in https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/31074 and should be in the next major version of mesa

See also https://github.com/NixOS/nixpkgs/pull/338109

Once that is released and in Nixpkgs, we need some minor patches to the mesa drv to support this and then this issue can be closed.
