From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.8 -> 0.1.9
Date: Sat, 14 Sep 2024 14:32:44 +0000
Message-ID: <341824.c2351012845@nixpkgs.nixlore.dev>
In-Reply-To: <341824@nixpkgs.nixlore.dev>
References: <341824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341824#issuecomment-2351012845
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 341824` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- niri

EDIT: nixpkgs-review actually built the package properly

My periodic garbage collection just removed the reference so when nixpkgs-review was checking for paths, it didn't exist.
