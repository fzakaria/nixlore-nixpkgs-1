From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Sat, 04 Jan 2025 02:27:25 +0000
Message-ID: <370661.c2570011805@nixpkgs.nixlore.dev>
In-Reply-To: <370661@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#issuecomment-2570011805
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to revert the Qt thing because of the scope (e.g. `qt6Packages.callPackage` with a `stdenv` argument).

@infinisil It looks like GHA eval breaks compatibility with the critical ofborg feature of failing the eval if anything in Nixpkgs triggers warnings. Unless I’m misunderstanding something we really need to get that fixed now that ofborg is gone.
