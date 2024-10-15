From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.metacoq: update for coq 8.20
Date: Tue, 15 Oct 2024 08:50:58 +0000
Message-ID: <341091.c2413279758@nixpkgs.nixlore.dev>
In-Reply-To: <341091@nixpkgs.nixlore.dev>
References: <341091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341091#issuecomment-2413279758
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4ever2 when modifying coqPackages like this, could you please check them on the coq-nix-toolbox: https://github.com/coq-community/coq-nix-toolbox?tab=readme-ov-file#testing-coqpackages-updates-in-nixpkgs that could avoid accidentaly breaking something (not saying that this one was wrong, but I'm a bit warry that this could happen)
