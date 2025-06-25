From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 25 Jun 2025 14:25:08 +0000
Message-ID: <417630.c3004991374@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-3004991374
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you first need to download the file, then use `nix store prefetch-file`. Are you trying to build `scructurizr-cli` before commit/push ? Because it will complain with the same issue and you can copy-paste the hashes it has found. (https://github.com/NixOS/nixpkgs/pull/417630/checks?check_run_id=44775688805)
