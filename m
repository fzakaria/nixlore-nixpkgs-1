From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumblebee: move to by-name
Date: Sat, 19 Apr 2025 05:40:49 +0000
Message-ID: <399940.c2816552457@nixpkgs.nixlore.dev>
In-Reply-To: <399940@nixpkgs.nixlore.dev>
References: <399940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399940#issuecomment-2816552457
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added back the ability to override `nvidia_x11`, probably best to keep it since it's pretty hard to due with `overrideAttrs`.
