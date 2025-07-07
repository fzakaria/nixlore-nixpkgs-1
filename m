From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: fix build by downgrading to python 3.12
Date: Mon, 07 Jul 2025 06:56:16 +0000
Message-ID: <422222.c3043694485@nixpkgs.nixlore.dev>
In-Reply-To: <422222@nixpkgs.nixlore.dev>
References: <422222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422222#issuecomment-3043694485
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want to have a trial on paraview-6.0.0 built with system vtk 9.5
run `nix profile install github:qbisi/nur-fem#paraview`

I will open a pr for new paraview 6.0 once i have resolved all blocking threads for upgrading vtk to 9.5
