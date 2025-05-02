From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.h5io: 0.2.1 -> 0.2.5
Date: Fri, 02 May 2025 21:00:40 +0000
Message-ID: <403731.c2848112736@nixpkgs.nixlore.dev>
In-Reply-To: <403731@nixpkgs.nixlore.dev>
References: <403731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403731#issuecomment-2848112736
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still getting `FAILED h5io/tests/test_io.py::test_state_with_pathlib - AttributeError: property '_raw_path' of 'PosixPath' object has no setter` for `python313Packages.h5io`

Aha, it's a known bug: https://github.com/h5io/h5io/issues/86 Kind of a hassle to find, didn't show up when you build the package standalone, didn't show up in `nixpkgs-review rev HEAD`.

Disabled the failing test. Queuing up nixpkgs review.
