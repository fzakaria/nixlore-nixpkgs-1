From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 06 Oct 2025 08:43:44 +0000
Message-ID: <394444.c3370526278@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3370526278
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `cmake-4` is default in `master` I see the following build failures:
- `libunarr`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `innoextract`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `fuzzylite`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `flare`: `Compatibility with CMake < 3.5 has been removed from CMake.`

Did not seem like it was fixed in `staging-next` (it's the same subset of packages from [the comment above](https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3314748795))
