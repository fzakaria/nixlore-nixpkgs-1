From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: update to new minor versions
Date: Thu, 14 Nov 2024 20:15:29 +0000
Message-ID: <355965.c2477326047@nixpkgs.nixlore.dev>
In-Reply-To: <355965@nixpkgs.nixlore.dev>
References: <355965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355965#issuecomment-2477326047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    postgresql12JitPackages.timescaledb_toolkit
    postgresql13JitPackages.timescaledb_toolkit
    postgresql14JitPackages.timescaledb_toolkit
    postgresql15JitPackages.timescaledb_toolkit
```

Those are already broken on master, I think. I saw that a couple of days ago, but haven't been able to figure it out, yet.
