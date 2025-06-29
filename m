From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Sun, 29 Jun 2025 14:05:18 +0000
Message-ID: <420978.c3016729079@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#issuecomment-3016729079
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval results:

# Performance comparison

This compares the performance of this branch against its pull request base branch (e.g., 'master')

For further help please refer to: [ci/README.md](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md)

| metric | mean_before | mean_after | mean_diff | mean_%_change | p_value | t_stat |
| - | - | - | - | - | - | - |
| cpuTime | 34.6244 | 35.5173 | 0.8929 | 2.7654 | 0.0000 | 6.0484 |
| envs.bytes | 722236245.7143 | 722238247.6190 | 2001.9048 | 0.0002 | 0.0262 | 2.3061 |
| envs.elements | 52532706.7143 | 52532831.8333 | 125.1190 | 0.0001 | 0.0262 | 2.3061 |
| envs.number | 37746824.0000 | 37746949.1190 | 125.1190 | 0.0002 | 0.0262 | 2.3061 |
| gc.cycles | 10.0238 | 10.0238 | - | - | - | - |
| gc.heapSize | 2919987590.0952 | 2930773040.7619 | 10785450.6667 | 0.4331 | 0.0201 | 2.4187 |
| gc.totalBytes | 5428494059.8095 | 5446079020.9524 | 17584961.1429 | 0.3206 | 0.0000 | 11.3671 |
| list.bytes | 101814500.1905 | 101814500.1905 | - | - | - | - |
| list.concats | 2267136.1905 | 2267136.1905 | - | - | - | - |
| list.elements | 12726812.5238 | 12726812.5238 | - | - | - | - |
| nrAvoided | 41709734.8095 | 41773615.9762 | 63881.1667 | 0.1510 | 0.0000 | 10.8709 |
| nrExprs | 1751179.6429 | 1751180.6429 | 1.0000 | 0.0001 | - | inf |
| nrFunctionCalls | 34583653.9286 | 34583653.9286 | - | - | - | - |
| nrLookups | 15902280.3333 | 15902405.4524 | 125.1190 | 0.0005 | 0.0262 | 2.3061 |
| nrOpUpdateValuesCopied | 88463730.5000 | 89213917.9048 | 750187.4048 | 0.8395 | 0.0000 | 11.4927 |
| nrOpUpdates | 3667181.5476 | 3698559.0714 | 31377.5238 | 0.8321 | 0.0000 | 11.3811 |
| nrPrimOpCalls | 18657450.0476 | 18657450.0476 | - | - | - | - |
| nrThunks | 44221401.9762 | 44222778.2857 | 1376.3095 | 0.0019 | 0.0262 | 2.3061 |
| sets.bytes | 1975007129.9048 | 1989058200.7619 | 14051070.8571 | 0.7095 | 0.0000 | 11.3930 |
| sets.elements | 116506831.5238 | 117322151.2857 | 815319.7619 | 0.6969 | 0.0000 | 11.3986 |
| sets.number | 6931114.0952 | 6993986.2619 | 62872.1667 | 0.9495 | 0.0000 | 11.3210 |
| sizes.Attr | 16.0000 | 16.0000 | - | - | - | - |
| sizes.Bindings | 16.0000 | 16.0000 | - | - | - | - |
| sizes.Env | 8.0000 | 8.0000 | - | - | - | - |
| sizes.Value | 24.0000 | 24.0000 | - | - | - | - |
| symbols.bytes | 1526738.8095 | 1526738.8095 | - | - | - | - |
| symbols.number | 118400.5476 | 118400.5476 | - | - | - | - |
| time.cpu | 34.6244 | 35.5173 | 0.8929 | 2.7654 | 0.0000 | 6.0484 |
| time.gc | 5.7797 | 5.9958 | 0.2161 | 3.9642 | 0.0004 | 3.8551 |
| time.gcFraction | 0.1929 | 0.1945 | 0.0016 | 1.1349 | 0.1975 | 1.3101 |
| values.bytes | 1444959578.2857 | 1444992609.7143 | 33031.4286 | 0.0014 | 0.0262 | 2.3061 |
| values.number | 60206649.0952 | 60208025.4048 | 1376.3095 | 0.0014 | 0.0262 | 2.3061 |

# Packages

 Added packages (0)

 Removed packages (0)

 Changed packages (0)
