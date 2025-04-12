From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: 0.5.20 -> 0.6.13
Date: Sat, 12 Apr 2025 09:59:21 +0000
Message-ID: <346139.c2798766629@nixpkgs.nixlore.dev>
In-Reply-To: <346139@nixpkgs.nixlore.dev>
References: <346139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346139#issuecomment-2798766629
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing to build because the new devpod depends on `webkitgtk_4_1`, trivial to fix. Related to https://github.com/NixOS/nixpkgs/issues/360897
