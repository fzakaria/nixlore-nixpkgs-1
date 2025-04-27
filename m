From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: Fix reference to non-existing attribute
Date: Sun, 27 Apr 2025 08:44:05 +0000
Message-ID: <402226.rc2062565431@nixpkgs.nixlore.dev>
In-Reply-To: <402226.patch.fdf05e499174@nixpkgs.nixlore.dev>
References: <402226@nixpkgs.nixlore.dev> <402226.patch.fdf05e499174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402226#discussion_r2062565431
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1389,6 +1389,7 @@ in
>    tuxguitar = runTest ./tuxguitar.nix;
>    twingate = runTest ./twingate.nix;
>    typesense = handleTest ./typesense.nix { };
> +  tzupdate = handleTest ./tzupdate { };

I understand we should be using `runTest` now, so the `make-test-python` import is unnecessary.
