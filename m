From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 22:15:15 +0000
Message-ID: <275484.c1863546959@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#issuecomment-1863546959
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So having an add_header statement in a location block means all the add_header statements from the parent block get ignored? Ouch. Yeah that makes sense then.
