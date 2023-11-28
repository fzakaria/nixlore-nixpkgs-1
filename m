From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 10:04:03 +0000
Message-ID: <270525.c1829488076@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829488076
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see some avx instructions in the diff between the two linked Hydra builds: https://gist.github.com/SomeoneSerge/44c735db023bb22388dced33981c23af

EDIT: sse: https://gist.github.com/SomeoneSerge/f88ffa195b49a3e808bde7feccc45e38

> I agree that it would be nice to have a global flag to optimise packages and ideally this could happen via setting localSystem

Yea the global flag belongs to the scope of the RFC, this is an individual package though
