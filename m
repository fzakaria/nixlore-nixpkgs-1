From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Wed, 12 Jun 2024 21:26:58 +0000
Message-ID: <318647.c2163930246@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2163930246
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I misread your comment...

#### Original reply:

> It does look like [`Microsoft.Extensions.DependencyInjection` is included in the dependency list](https://github.com/l0b0/nixpkgs/blob/nexusmods-app-update/pkgs/by-name/ne/nexusmods-app/deps.nix?rgh-link-date=2024-06-12T20%3A55%3A58Z#L226), though.

A transient dependency is a dependency _of another_ dependency, so I guess that's why it's missing?
