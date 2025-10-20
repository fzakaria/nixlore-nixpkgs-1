From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitlab-runner: extraPackages has no effect as shell executor
Date: Mon, 20 Oct 2025 16:02:36 +0000
Message-ID: <420039.c3422742562@nixpkgs.nixlore.dev>
In-Reply-To: <420039@nixpkgs.nixlore.dev>
References: <420039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420039#issuecomment-3422742562
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, based on the current state of the module, this is how it is meant to be used (https://github.com/NixOS/nixpkgs/blob/2ad4dc8cfbb5954cb22ccf8f6adc9da1113b6482/nixos/modules/services/continuous-integration/gitlab-runner.nix#L802).
