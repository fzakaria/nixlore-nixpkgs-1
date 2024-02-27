From: "PierreBeucher" <PierreBeucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] novops: init at v0.12.0
Date: Tue, 27 Feb 2024 13:00:21 +0000
Message-ID: <290658.c1966496418@nixpkgs.nixlore.dev>
In-Reply-To: <290658@nixpkgs.nixlore.dev>
References: <290658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290658#issuecomment-1966496418
X-GitHub-Login: PierreBeucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed this lockfile should be temporary, it contains a depency on direct-link to Github repo for `vaultrs` which forced me to include it here. There's a new maintainer on vaultrs so hopefully it'll get merged soon
