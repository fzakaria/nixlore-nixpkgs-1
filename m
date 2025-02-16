From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sun, 16 Feb 2025 10:15:38 +0000
Message-ID: <382369.c2661359907@nixpkgs.nixlore.dev>
In-Reply-To: <382369@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#issuecomment-2661359907
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lsof -i :1234

```
COMMAND     PID USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
node       7231 zupo   13u  IPv4 0xf221e680ffb1b9d6      0t0  TCP *:search-agent (LISTEN)
ssh       87800 zupo    5u  IPv6 0x8dc076cf21014dda      0t0  TCP localhost:search-agent (LISTEN)
ssh       87800 zupo    6u  IPv4 0x16cc71eabb3ccfdf      0t0  TCP localhost:search-agent (LISTEN)
Google    99313 zupo   38u  IPv6 0x731ae9acde4f50c3      0t0  TCP localhost:49474->localhost:search-agent (CLOSE_WAIT)
```

`elm-land build` seems to work fine.
