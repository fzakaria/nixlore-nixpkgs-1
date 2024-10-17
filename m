From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.protobuf: propagate pkgs.protobuf
Date: Thu, 17 Oct 2024 22:06:20 +0000
Message-ID: <349270.rc1805499438@nixpkgs.nixlore.dev>
In-Reply-To: <349270.patch.c3777a81ecaa@nixpkgs.nixlore.dev>
References: <349270@nixpkgs.nixlore.dev> <349270.patch.c3777a81ecaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349270#discussion_r1805499438
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix

RE: Splicing

Unless there's even more magic that I know not of, I think splicing doesn't work this way yet:

![image](https://github.com/user-attachments/assets/a6f21b61-d994-45cf-b939-cb987754c550)

But maybe that's what @Artturin's https://github.com/NixOS/nixpkgs/pull/349316 would change?
