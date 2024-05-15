From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build
Date: Wed, 15 May 2024 13:15:12 +0000
Message-ID: <311819.c2112489522@nixpkgs.nixlore.dev>
In-Reply-To: <311819@nixpkgs.nixlore.dev>
References: <311819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311819#issuecomment-2112489522
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird. The derivation that actually hits the failure is `nixosTests.allDrivers.virtualbox.simple-cli`.

The normal wayland is fine.
