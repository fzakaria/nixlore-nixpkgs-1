From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 20 Sep 2025 07:54:25 +0000
Message-ID: <394444.c3314748795@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3314748795
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 77b73f80712534cf6bb8d2c1c907e1157692f0d1 broke quite a few packages on` staging`. Some on my system that fail right now:

- `fuzzylite`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `libunarr`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `innoextract`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `flare`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `cdrkit`: ` No cmake_minimum_required command is present.  A line of code such as`
- `yajl`: `Compatibility with CMake < 3.5 has been removed from CMake.`
- `libvdpau-va-gl`: `Compatibility with CMake < 3.5 has been removed from CMake.`
