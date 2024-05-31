From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 31 May 2024 17:23:51 +0000
Message-ID: <294504.c2142686076@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2142686076
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this (with the current revision hash) but it seems you don't have the `libpq` library at the top level, in that branch, as you do in this PR.

```bash
caffeinate -i -- time nix build -L 'github:wolfgangwalther/nixpkgs/ld64-postgresql-outputs#libpq' --keep-going
```

Please let me know what I should be running, and I'll see where I get — once all the dependencies have built, I'll be able to test various combinations. I have less capacity than my CPU for the next fortnight.
