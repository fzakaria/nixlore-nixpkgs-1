From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.0.8
Date: Mon, 19 Aug 2024 10:47:46 +0000
Message-ID: <314299.c2296275679@nixpkgs.nixlore.dev>
In-Reply-To: <314299@nixpkgs.nixlore.dev>
References: <314299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314299#issuecomment-2296275679
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update made a test very unreliable: `nixosTests.networking.scripted.dhcpSimple`
And that's causing issues, as it's a `nixos-unstable` channel blocker, and over time it's become near impossible to make the test succeed.
