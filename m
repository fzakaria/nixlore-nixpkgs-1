From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redlib: harden systemd service
Date: Sun, 06 Apr 2025 09:56:27 +0000
Message-ID: <395856.c2781339090@nixpkgs.nixlore.dev>
In-Reply-To: <395856@nixpkgs.nixlore.dev>
References: <395856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395856#issuecomment-2781339090
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for testing.
> 
> I get the same error message when trying to test nixpkgs master with `nix build .#nixosTests.redlib`. When running `nix build .#nixosTests.redlib.driver` and then `./result/bin/nixos-test-driver` the tests for nixpkgs master as well as this patch pass without issues. I don't know what the differences between these ways to run tests are.

Well that is a bit disappointing. It makes testing a bit pointless lol. I assumed it would be erroring from struggling to write data.

Either way, I just setup a temporary instance and all seems good.
