From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Sat, 22 Feb 2025 20:59:39 +0000
Message-ID: <380683.c2676393603@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2676393603
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it's Coreutils, it's just an older version - it's bootstrapping using 9.4, and `-h` was only added in 9.5. Meanwhile, [the macOS test is failing somewhere else entirely](https://github.com/Rhys-T/nur-packages/actions/runs/13475419596/job/37653991672#step:8:108974), in code that shouldn't have _anything_ to do with these changes - it's claiming `ffi_prep_closure` is undeclared while it's trying to build Python's `ctypes` module!

Fixed by https://github.com/NixOS/nixpkgs/pull/383376.
