From: "mcbuddha" <mcbuddha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Mon, 14 Jul 2025 15:16:21 +0000
Message-ID: <383225.c3069982269@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3069982269
X-GitHub-Login: mcbuddha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to "fix" it by running
```console
$ sudo chown 62585:62585 /var/lib/private/technitium-dns-server
```
:man_shrugging:
