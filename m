From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: don't include empty directories
Date: Tue, 10 Sep 2024 03:46:38 +0000
Message-ID: <340778.c2339549683@nixpkgs.nixlore.dev>
In-Reply-To: <340778@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778#issuecomment-2339549683
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably at least should find a way to warn people affected by #338227, because an empty folder is invisible to e.g. `git status` so people using `nix-build` will have no idea why their commands don't work when they "didn't change anything" >_>
