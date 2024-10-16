From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 16 Oct 2024 07:07:04 +0000
Message-ID: <347222.c2415910470@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2415910470
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can help test this on aarch64-linux nixos, but I'm not sure what commands to run to test the build. I've cloned the repo and switched to this branch, but then I'm still trying to figure out what to do next to help out.

You can debug this page by running `nix-build -A <pkg>` to find all of the issues of the package.
