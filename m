From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 02 May 2024 21:01:26 +0000
Message-ID: <303286.c2091575432@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2091575432
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of improvements on the lua side for this release. There is a big last one pending in staging then I'll need to fix 2/3 of 3 packages for ZHF. 
I would like to bring neovim plugin transitive dependencies in the wrapper (e.g, you install rocks.nvim, it brings all its lua dependencies in scope, which doesnt work at the moment). I have it working locally and it shouldn't be breaking but I will have other people betatest.
