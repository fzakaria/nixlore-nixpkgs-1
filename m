From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Migrate rev -> tag batch 1
Date: Thu, 19 Jun 2025 18:48:16 +0000
Message-ID: <418147.c2988892473@nixpkgs.nixlore.dev>
In-Reply-To: <418147@nixpkgs.nixlore.dev>
References: <418147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418147#issuecomment-2988892473
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that this move is on the opposite direction of forcing reproducibility principle! reproducibility was the goal of nix and as far as i know it still is. if we go to this path we basically will add a new class of bugs, which i use nix to prevent them!
