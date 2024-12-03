From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gitlab: 17.3.7 -> 17.5.2
Date: Tue, 03 Dec 2024 13:11:53 +0000
Message-ID: <360348.r2475643054@nixpkgs.nixlore.dev>
In-Reply-To: <360348@nixpkgs.nixlore.dev>
References: <360348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360348#pullrequestreview-2475643054
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failing cherry-picks check can be attributed to https://github.com/xanderio/nixpkgs/commit/571c71e6f73af34a229414f51585738894211408 not being present in 24.05.

Reviewed-by: osnyx <osnyx@users.noreply.github.com>
