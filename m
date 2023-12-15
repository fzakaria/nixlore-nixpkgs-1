From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: return to merged runtime directory; preserve runtime directories
Date: Fri, 15 Dec 2023 13:50:38 +0000
Message-ID: <274460.c1857914379@nixpkgs.nixlore.dev>
In-Reply-To: <274460@nixpkgs.nixlore.dev>
References: <274460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274460#issuecomment-1857914379
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably since the path is `/run/kea/kea-dhcp4.socket`, not `/run/kea/dhcp4.sock`?
