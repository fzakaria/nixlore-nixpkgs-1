From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{etcd3,limits}: fix build
Date: Sun, 27 Oct 2024 06:33:36 +0000
Message-ID: <351570.c2439874522@nixpkgs.nixlore.dev>
In-Reply-To: <351570@nixpkgs.nixlore.dev>
References: <351570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351570#issuecomment-2439874522
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most importantly, `python3.11-aetcd-1.0.0a4.drv`
```
Checking runtime dependencies for aetcd-1.0.0a4-py3-none-any.whl
  - protobuf<5,>4 not satisfied by version 5.28.2
```
