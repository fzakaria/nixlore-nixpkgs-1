From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Thu, 11 Jul 2024 04:19:27 +0000
Message-ID: <325996.c2221993705@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2221993705
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd.services.knot.serviceConfig.ProtectSystem = lib.mkForce "true";`

```
$ knotc zone-backup +backupdir /var/spool/backup
OK
```

Is it the final solution, can I safely keep it nixos configuration?
