From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Tue, 06 May 2025 20:51:28 +0000
Message-ID: <403479.c2855944918@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#issuecomment-2855944918
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build nixpkgs#libGL --print-out-paths --system x86_64-darwin
error: expected flake output attribute 'legacyPackages.x86_64-darwin.libGL' to be a derivation or path but found null: null
```
Okay so yeah, `libGL` is not a thing on darwin - so non-darwin on that is fine!
