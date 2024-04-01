From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Mon, 01 Apr 2024 20:05:51 +0000
Message-ID: <296709.c2030469767@nixpkgs.nixlore.dev>
In-Reply-To: <296709@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#issuecomment-2030469767
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.17 doesn't look good, it contains a backport for https://github.com/NixOS/nix/commit/8aaa8749789aceff0b11d97d19ef290e8c26fe9f, but not for the follow-up fix (https://github.com/NixOS/nix/pull/9867).

cc @NixOS/nix-team
