From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests/acme: check consistent account hash
Date: Fri, 07 Jun 2024 21:09:45 +0000
Message-ID: <286999.c2155557373@nixpkgs.nixlore.dev>
In-Reply-To: <286999@nixpkgs.nixlore.dev>
References: <286999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286999#issuecomment-2155557373
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added yet another check for the legacy default behaviour of NixOS<=23.11 in https://github.com/flyingcircusio/nixpkgs/tree/acme-accounts-compatibility-hash [100d313](https://github.com/NixOS/nixpkgs/commit/100d31317cfe26d944f0f6f2bcb6a3e81a2bdd53)
>
> (also had to rebase to latest master to pull in #317257)

Perhaps for what you are testing, you could simply check if the accounts folder contains > 1 subfolder after this test succeeds. It will give you a bit more portability - you won't need two hardcoded hashes in the test.
