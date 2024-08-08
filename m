From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus cannot create new instances
Date: Thu, 08 Aug 2024 22:10:22 +0000
Message-ID: <333293.c2276752680@nixpkgs.nixlore.dev>
In-Reply-To: <333293@nixpkgs.nixlore.dev>
References: <333293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333293#issuecomment-2276752680
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not that I remember.

`/etc/subuid` is
```none
root:1000000:1000000000
anselmschueler:100000:65536
```

`/etc/subgid` is
````none
root:1000000:1000000000
anselmschueler:100000:65536
```
