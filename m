From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rosegarden / dssi
Date: Wed, 08 Jan 2025 23:15:15 +0000
Message-ID: <370694.c2578859228@nixpkgs.nixlore.dev>
In-Reply-To: <370694@nixpkgs.nixlore.dev>
References: <370694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370694#issuecomment-2578859228
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to 1d06dea0925116003308107841dd861d5d9908dc (https://github.com/NixOS/nixpkgs/pull/365887). `dssi` builds at both parents of that merge commit, but breaks at the merge. FYI @ck3d @MarcWeber
