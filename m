From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: test distribution specific features
Date: Sun, 22 Sep 2024 14:08:30 +0000
Message-ID: <343641.c2366806430@nixpkgs.nixlore.dev>
In-Reply-To: <343641@nixpkgs.nixlore.dev>
References: <343641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343641#issuecomment-2366806430
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this is a response to the recent regression in wireguard support? It's more of a problem with upstream test/release tooling than something we should solve with comprehensive downstream testing. I suggest we focus on testing distribution specific things like tun/tap support and leave the rest to the upstream,  and it would be great if this can be part of upstream CI.
