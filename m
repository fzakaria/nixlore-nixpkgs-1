From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zarr: 3.0.1 -> 2.18.3
Date: Tue, 11 Feb 2025 03:47:48 +0000
Message-ID: <380002.c2649742206@nixpkgs.nixlore.dev>
In-Reply-To: <380002@nixpkgs.nixlore.dev>
References: <380002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380002#issuecomment-2649742206
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to set `passthru.skipBulkUpdate = true` (and remove that line again in https://github.com/NixOS/nixpkgs/pull/373248).
