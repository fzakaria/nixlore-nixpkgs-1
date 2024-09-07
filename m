From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.quantities: prevent arbitrary code eval
Date: Sat, 07 Sep 2024 20:22:50 +0000
Message-ID: <339916.c2336430220@nixpkgs.nixlore.dev>
In-Reply-To: <339916@nixpkgs.nixlore.dev>
References: <339916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339916#issuecomment-2336430220
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we might be better patching 24.05 instead of bumping, there could be a few compatibility risks with the other changes.
