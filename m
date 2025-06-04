From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.hasCmakeConfigModules: init
Date: Wed, 04 Jun 2025 13:52:08 +0000
Message-ID: <410516.c2940129204@nixpkgs.nixlore.dev>
In-Reply-To: <410516@nixpkgs.nixlore.dev>
References: <410516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410516#issuecomment-2940129204
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi , this PR [broke OTB package](https://github.com/NixOS/nixpkgs/issues/413822) . 


Why change of `buildInputs` to `propagatedBuildInputs` in  https://github.com/NixOS/nixpkgs/pull/410516/commits/bb3d46c9943623f078d3fcd46a336b3c5d9346c0 was needed ? Is it possible to revert this particular change ? I also suggest to run full nixpkgs-review for this kind of library changes.
