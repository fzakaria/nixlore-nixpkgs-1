From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: add system-samba.slice
Date: Thu, 11 Jan 2024 00:03:21 +0000
Message-ID: <279917.c1885952425@nixpkgs.nixlore.dev>
In-Reply-To: <279917@nixpkgs.nixlore.dev>
References: <279917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279917#issuecomment-1885952425
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Starting a slice would only activate the cgroup that are going to contain the services, not the services themselves.

That's the part that I was missing. In that case, I agree that the target should stay.
