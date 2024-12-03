From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: 18.2.0 -> 19.0.3
Date: Tue, 03 Dec 2024 20:36:17 +0000
Message-ID: <360805.c2515501081@nixpkgs.nixlore.dev>
In-Reply-To: <360805@nixpkgs.nixlore.dev>
References: <360805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360805#issuecomment-2515501081
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcelCoding I have just investigated the missing `jq` and had a look at the [r-ryantm logs](https://nixpkgs-update-logs.nix-community.org/angular-language-server/2024-11-07.log): `jq` is indeed missing at the `runtimeInputs`.

If you still have the patience with me to fix this in this pr I appreciate it. Otherwise, I'll open a separate pr.

Either way,  thank you for pointing that out.
