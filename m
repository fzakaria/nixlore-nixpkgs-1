From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests/acme: check consistent account hash
Date: Thu, 06 Jun 2024 13:20:52 +0000
Message-ID: <286999.c2152465994@nixpkgs.nixlore.dev>
In-Reply-To: <286999@nixpkgs.nixlore.dev>
References: <286999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286999#issuecomment-2152465994
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added yet another check for the legacy default behaviour of NixOS<=23.11 in https://github.com/flyingcircusio/nixpkgs/tree/acme-accounts-compatibility-hash 100d31317cfe26d944f0f6f2bcb6a3e81a2bdd53

(also had to rebase to latest master to pull in #317257)
