From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra likely due to pkg-config on Darwin
Date: Tue, 08 Oct 2024 14:38:28 +0000
Message-ID: <346425.c2400041435@nixpkgs.nixlore.dev>
In-Reply-To: <346425@nixpkgs.nixlore.dev>
References: <346425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346425#issuecomment-2400041435
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scratch that, I think the culprit might be `libgeotiff`. Am trying the fix for `proj` on it as well: https://github.com/b-rodrigues/nixpkgs/blob/b1a7f21c1ecca85ac7dad0cc2f4d0f480f35968a/pkgs/development/libraries/libgeotiff/default.nix#L39

I’ll report the results once it’s done building.
