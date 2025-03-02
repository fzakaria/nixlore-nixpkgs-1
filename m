From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Sun, 02 Mar 2025 22:03:30 +0000
Message-ID: <379703.c2692930463@nixpkgs.nixlore.dev>
In-Reply-To: <379703@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#issuecomment-2692930463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rescript-editor-analsysis derivation is for an internal binary that should not be exposed to the users. How should I go about doing that?

In this case, don't add it to `all-packages.nix`. You can try to in-line a `callPackage` in the derivation that uses it.
