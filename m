From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 2024.3.1 -> 2024.5.0
Date: Sun, 19 May 2024 18:16:21 +0000
Message-ID: <312743.c2119319480@nixpkgs.nixlore.dev>
In-Reply-To: <312743@nixpkgs.nixlore.dev>
References: <312743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312743#issuecomment-2119319480
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
inherit (vaultwarden.meta) maintainers;
```

And from default.nix

```
maintainers = with maintainers; [ dotlambda SuperSandro2000 ];
```

Unsure why the label wasn't added automatically
