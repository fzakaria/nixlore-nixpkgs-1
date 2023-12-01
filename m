From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-config.drv` fails to build with nix from master
Date: Fri, 01 Dec 2023 11:20:28 +0000
Message-ID: <271146.c1835918409@nixpkgs.nixlore.dev>
In-Reply-To: <271146@nixpkgs.nixlore.dev>
References: <271146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271146#issuecomment-1835918409
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I have my fingerprints all over the module...
The reason it escalates warnings to errors is https://github.com/NixOS/nixpkgs/pull/139075#discussion_r733615550
Maybe we could make the activation script print warnings instead, so we don't have to do this kind of thing.

Anyway, the simplest fix is to use the new syntax.
@NobbZ, could you try #271423?
