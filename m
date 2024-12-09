From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Correct way to declare a systemd units that uses a templated unit
Date: Mon, 09 Dec 2024 06:55:43 +0000
Message-ID: <361822.c2527087481@nixpkgs.nixlore.dev>
In-Reply-To: <361822@nixpkgs.nixlore.dev>
References: <361822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361822#issuecomment-2527087481
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to specify `overrideStrategy = "asDropin";`. This has only been possible since https://github.com/NixOS/nixpkgs/pull/186314, and (of course) it hasn't been documented in the manual yet.
