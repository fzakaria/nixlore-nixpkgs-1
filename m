From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.3.1 -> 0.3.2
Date: Fri, 23 Aug 2024 21:40:30 +0000
Message-ID: <336756.c2307845473@nixpkgs.nixlore.dev>
In-Reply-To: <336756@nixpkgs.nixlore.dev>
References: <336756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336756#issuecomment-2307845473
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the previous PR (0.3.0 -> 0.3.1), it also fails in hatch:

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/336526

```
2 packages failed to build:
hatch hatch.dist

4 packages built:
python311Packages.uv python311Packages.uv.dist uv uv.dist
```

as well as 0.2.37 -> 0.3.0:

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/336159

```
2 packages failed to build:
hatch hatch.dist

4 packages built:
python311Packages.uv python311Packages.uv.dist uv uv.dist
```
