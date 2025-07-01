From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Tue, 01 Jul 2025 10:13:53 +0000
Message-ID: <394444.c3023178085@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3023178085
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since CMake 4 is not really backward compatible with older versions and there are far too many breakages because of that, can we go with introducing a separate `cmake_4`?
Aside from speeding up builds, it finally has [support for `import std;` with GCC](https://gitlab.kitware.com/cmake/cmake/-/merge_requests/10023).
