From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Attempt to fix nsight.
Date: Tue, 25 Mar 2025 23:49:39 +0000
Message-ID: <384560.c2752786598@nixpkgs.nixlore.dev>
In-Reply-To: <384560@nixpkgs.nixlore.dev>
References: <384560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384560#issuecomment-2752786598
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase on top of master which updates cudaPackages to 12.8 and cudnn to 9.8 so you can drop that changes from your PR and focus only on the nsight fix.
