From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgx_ulid: init at 0.2.0
Date: Mon, 06 Jan 2025 20:00:09 +0000
Message-ID: <371463.rc1904580609@nixpkgs.nixlore.dev>
In-Reply-To: <371463.rc1904453067@nixpkgs.nixlore.dev>
References: <371463@nixpkgs.nixlore.dev> <371463.rc1904453067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371463#discussion_r1904580609
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/pgx_ulid.nix b/nixos/tests/postgresql/pgx_ulid.nix

> I don't see anything specific in those tests that might need a VM test - we could achieve the same with a test based on postgresqlTestExtension. There are a few examples of this in other extensions.

Thanks for pointing out this function - the only reason I have used the VM tests is because I was not aware of it. Will replace them.

> Those don't use any expectations, yet - just basic running of SELECT statements. I wonder whether we could extend postgresqlTextExtension to support pgtap-based basic tests.

It is not a big deal since the tests I have provided are meant to be rather smokish, so the lack of assertions should be fine for now.
