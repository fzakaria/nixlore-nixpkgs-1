From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.morecantile: 5.3.0 -> 5.4.2
Date: Fri, 20 Sep 2024 23:50:32 +0000
Message-ID: <343354.c2364759674@nixpkgs.nixlore.dev>
In-Reply-To: <343354@nixpkgs.nixlore.dev>
References: <343354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343354#issuecomment-2364759674
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```sh
error: builder for '/nix/store/3y0hvrzhbx1d6y7yrzafds1zw0d02iib-python3.12-morecantile-5.4.2.drv' failed with exit code 1;
       last 10 log lines:
       > >       assert tms.bbox == tms_bbox
       > E       assert BoundingBox(l...6368, top=0.0) == (100.23646734...50376368, 0.0)
       > E
       > E         At index 0 diff: 100.23646734667147 != 100.23646734667152
       > E         Use -v to get more diff
       >
       > tests/test_morecantile.py:430: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_morecantile.py::test_tiles_when_tms_bounds_and_provided_bounds_cross_antimeridian[bounds0-6-32750-tms_bbox0] - assert BoundingBox(l...6368, top=0.0) == (100.23646734...50376368, 0.0)
       > =================== 1 failed, 226 passed, 3 xfailed in 4.45s ===================
```
