From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix stop behavior
Date: Sun, 28 Jul 2024 11:06:19 +0000
Message-ID: <330574.c2254476497@nixpkgs.nixlore.dev>
In-Reply-To: <330574@nixpkgs.nixlore.dev>
References: <330574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330574#issuecomment-2254476497
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I'm missing something, but couldn't we just use `KillMode = "control-group"`?
