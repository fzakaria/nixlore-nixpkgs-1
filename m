From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 01:35:47 +0000
Message-ID: <293498.r1947804445@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#pullrequestreview-1947804445
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To support fixed-point arguments, we can implement `installBinaryPackage` via `<pkg>.overrideAttrs`, and give the `sourceRoot` argument another name. This way, `installBinaryPackage` will support both plain attribute set and `(finalAttrs: { ... })`
