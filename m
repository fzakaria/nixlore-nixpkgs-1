From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure with nose python 3.12
Date: Tue, 09 Jul 2024 00:11:20 +0000
Message-ID: <325657.c2215649697@nixpkgs.nixlore.dev>
In-Reply-To: <325657@nixpkgs.nixlore.dev>
References: <325657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325657#issuecomment-2215649697
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed `neofetch` in https://github.com/NixOS/nixpkgs/pull/325676 . The PR just replaces the `nose` package (unsupported in python 3.12) with `pynose` (https://pypi.org/project/pynose/) .
