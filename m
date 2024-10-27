From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{etcd3,limits}: fix build
Date: Sun, 27 Oct 2024 08:02:09 +0000
Message-ID: <351570.c2439898148@nixpkgs.nixlore.dev>
In-Reply-To: <351570@nixpkgs.nixlore.dev>
References: <351570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351570#issuecomment-2439898148
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried directly replacing `protobuf>4,<5` in `aetcd` then the build succeeded, but I am not sure if this will affect the function

All packages that depend on `aetcd` successfully built and passed the test, I think there should be no problem
