From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Fri, 28 Mar 2025 13:00:29 +0000
Message-ID: <393509.c2761300780@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2761300780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not communicate the intent behind the new packaging. The point was for this to support [RFC 134](https://github.com/NixOS/rfcs/blob/master/rfcs/0134-nix-store-layer.md), so if we merge this we'll have to get back to that, perhaps without the vendoring.

Okay, could you write down some guide what needs to be done to update nix in nixpkgs (there is already a README in their)?
I don't know how to do this and @Ericson2314 doesn't know either. Otherwise this code is not sustainable. It's the main reason we are still on 2.24 by default because I could not longer do any work on the code.
