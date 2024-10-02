From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Wed, 02 Oct 2024 13:35:50 +0000
Message-ID: <344866.c2388664128@nixpkgs.nixlore.dev>
In-Reply-To: <344866@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#issuecomment-2388664128
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah right. I also ran into this issue in my quick spike - that's where I gave up. Forgot to test it in this PR.

Anyway lets try fix these issues one by one now when this is merged. I also think we can start decoupling these problematic packages away from node2nix to buildNpmPackage.
