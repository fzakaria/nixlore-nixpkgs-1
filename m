From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyinotify
Date: Fri, 19 Jul 2024 08:11:34 +0000
Message-ID: <328374.c2238611533@nixpkgs.nixlore.dev>
In-Reply-To: <328374@nixpkgs.nixlore.dev>
References: <328374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328374#issuecomment-2238611533
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here the minimal steps to reproduce:
1. `git clone https://github.com/AdnanHodzic/auto-cpufreq.git`
2. `cd auto-cpufreq`
3. `nix flake update nixpkgs`
4. `nix build .`
