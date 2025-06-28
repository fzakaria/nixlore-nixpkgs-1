From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.accelerate: failure on darwin
Date: Sat, 28 Jun 2025 19:06:30 +0000
Message-ID: <420372.c3015987596@nixpkgs.nixlore.dev>
In-Reply-To: <420372@nixpkgs.nixlore.dev>
References: <420372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420372#issuecomment-3015987596
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tcb678 Could you try running `nix build github:r-ryantm/nixpkgs/9514b6618c9a60c54298e07d415c85b5c790623f#python3Packages.accelerate` again? I’m unable to reproduce the issue either locally or in the [GitHub Action](https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/15947233954).
