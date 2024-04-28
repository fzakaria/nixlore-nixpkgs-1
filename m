From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifimanager: 4.0.0 -> 4.0.5
Date: Sun, 28 Apr 2024 15:29:57 +0000
Message-ID: <307438.c2081521224@nixpkgs.nixlore.dev>
In-Reply-To: <307438@nixpkgs.nixlore.dev>
References: <307438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307438#issuecomment-2081521224
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any specific concerns other than adding a few dependencies?

Since it is experimental, shouldn't be it treated in a specific way? I know some packages has boolean inputs, but i dont get how it works
Could a mechanics like [this](https://github.com/NixOS/nixpkgs/blob/2cf2f3a306f5ea1f0e184b4317c4d50679ec49b3/pkgs/by-name/ct/ctx/package.nix#L12) be used?
