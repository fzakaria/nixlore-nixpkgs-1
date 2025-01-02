From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: fix strictDeps build
Date: Thu, 02 Jan 2025 18:32:16 +0000
Message-ID: <370303.c2568197311@nixpkgs.nixlore.dev>
In-Reply-To: <370303@nixpkgs.nixlore.dev>
References: <370303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370303#issuecomment-2568197311
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemed like `gtest` does not need to be in `nativeBuildInputs` any longer, since it built fine like that.
I don't have a platform which I can cross-compile to that has a true `canExecute` value, so I cannot say if it works with cross compilation.
