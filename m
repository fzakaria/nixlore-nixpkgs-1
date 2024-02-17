From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rerun: init at 0.13.0
Date: Sat, 17 Feb 2024 18:27:33 +0000
Message-ID: <289150.c1950277046@nixpkgs.nixlore.dev>
In-Reply-To: <289150@nixpkgs.nixlore.dev>
References: <289150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289150#issuecomment-1950277046
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python module fails at the very end with:
```
Running phase: addBuildInputRunpathsPhase
patchelf: not an ELF executable
```
