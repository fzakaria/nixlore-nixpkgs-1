From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 1.12.0 -> 2.2.0
Date: Sat, 16 Nov 2024 12:33:13 +0000
Message-ID: <356150.r2440359188@nixpkgs.nixlore.dev>
In-Reply-To: <356150@nixpkgs.nixlore.dev>
References: <356150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356150#pullrequestreview-2440359188
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on my live `x86-64_linux` deployment and it looks good! -> https://r.amorgan.xyz

I was able to add a recipe from URL, poked around and had a look through the logs for any errors.

No errors are being reported. There's just the `/run/secrets` warning which we're familiar with from previous versions:

```
Nov 16 11:51:31 plonkie mealie[1561880]: WARNING  2024-11-16T11:51:31 - Secrets directory '/run/secrets' cannot be read from. Check permissions
Nov 16 11:51:31 plonkie mealie[1561880]: WARNING  2024-11-16T11:51:31 - Secrets directory '/run/secrets' cannot be read from. Check permissions
```

but this upgrade is unrelated to that.

Reviewed-by: anoadragon453 <anoadragon453@users.noreply.github.com>
