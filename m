From: "mattfawcett" <mattfawcett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Tue, 16 Jan 2024 20:34:44 +0000
Message-ID: <271586.c1894471956@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1894471956
X-GitHub-Login: mattfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages.pyosmium` no longer builds with these upgrades due to it trying to patch something already patched in the latest version. Created https://github.com/NixOS/nixpkgs/pull/281389 to fix it.
