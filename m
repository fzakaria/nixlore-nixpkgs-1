From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 13:22:30 +0000
Message-ID: <317646.c2152474126@nixpkgs.nixlore.dev>
In-Reply-To: <317646@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#issuecomment-2152474126
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since bash is probably already loaded, maybe it's still efficient?

As it is runtime, I think we should use then: `runtimeShell`

![image](https://github.com/NixOS/nixpkgs/assets/5861043/9426eb03-d680-449e-aa70-523a9a459900)
