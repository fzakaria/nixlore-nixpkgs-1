From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Tue, 23 Apr 2024 08:05:35 +0000
Message-ID: <296686.c2071678236@nixpkgs.nixlore.dev>
In-Reply-To: <296686@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#issuecomment-2071678236
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks seem to have passed in the latest version: https://github.com/NixOS/nixpkgs/runs/16724617034

Maybe it's related to `buildComposerProject`?
Judging by other packages using it (firefly-iii), seems like so: https://github.com/NixOS/nixpkgs/runs/23906932987
