From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Tue, 21 Nov 2023 05:26:55 +0000
Message-ID: <268871.c1820264469@nixpkgs.nixlore.dev>
In-Reply-To: <268871@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#issuecomment-1820264469
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notably didn't include these notes on `lib.systems`, because I'm not maintaining that and barely understand it:

Expand for drafty lib.systems release notes
### Platforms
- Added `lib.systems.equals`
- GCC feature support for architectures `x86-64`, `x86-64-v2`, `x86-64-v3`, `x86-64-v4`, `nehalem`, `alderlake` and `znver4`
- Better support for Rust cross compilation (https://github.com/NixOS/nixpkgs/pull/233628)
- New elaborated platform properties:
  - `hasSharedLibraries`
  - `ubootArch`
- New doubles:
  - "mips-linux" "mips64-linux" "mips-none" "mips64-none"
- New platforms:
  - bluefield2
- New examples:
  - bluefield2
  - gnu64_simplekernel
  - mips64-embedded
  - mips-embedded
- Removed examples:
  - mipsisa32r6-linux-gnu
  - mipsisa32r6el-linux-gnu
  - mipsisa64r6-linux-gnuabin32
  - mipsisa64r6el-linux-gnuabin32
  - mipsisa64r6-linux-gnuabi64
  - mipsisa64r6el-linux-gnuabi64

Ping @alyssais @Ericson2314 @amjoseph-nixpkgs
