From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.clip-server: init at 0.8.3
Date: Tue, 04 Jun 2024 21:45:36 +0000
Message-ID: <317305.c2148466717@nixpkgs.nixlore.dev>
In-Reply-To: <317305@nixpkgs.nixlore.dev>
References: <317305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317305#issuecomment-2148466717
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently fails with:
```
       > Checking runtime dependencies for clip_server-0.8.3-py3-none-any.whl
       >   - docarray==0.21.0 not satisfied by version 0.40.0
       >   - open-clip-torch<2.9.0,>=2.8.0 not satisfied by version 2.24.0
```
Upstream issues:
- https://github.com/jina-ai/clip-as-service/issues/950
- https://github.com/jina-ai/clip-as-service/issues/951
