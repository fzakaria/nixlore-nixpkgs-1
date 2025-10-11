From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `nodePackages.rollup` failed to execute, NixOS 23.11
Date: Sat, 11 Oct 2025 17:00:51 +0000
Message-ID: <294183.c3393503387@nixpkgs.nixlore.dev>
In-Reply-To: <294183@nixpkgs.nixlore.dev>
References: <294183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294183#issuecomment-3393503387
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Mag1cByt3s](https://github.com/Mag1cByt3s) Feel free to add it back, but not under nodePackages.

I had no luck getting it built yet.

Instead I went a different route and ended up pre vendoring the dependencies outside of nix using yarn.

Like so: https://github.com/Red-Flake/packages/blob/cffba2eafdfb51f91da0f5f0273c865b90571b69/pkgs/bloodhound-ce/package.nix#L52

For sure that is not the best nix-friendly approach but for now it seems to work.
