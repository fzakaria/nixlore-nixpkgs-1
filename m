From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Wed, 20 Dec 2023 08:33:24 +0000
Message-ID: <275484.c1864063863@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1864063863
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for that explanation, now the situation makes definitely more sense to me. So but that also means that we have to update all our nixos modules to follow that then (not saying that you ha e to do that, just for double checking my assumption)? Otherwise the http3 support is basically broken afterwards, isn't it?
