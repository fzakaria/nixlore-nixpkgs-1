From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dxvk_2: 2.3 -> 2.3.1
Date: Sat, 27 Apr 2024 02:01:29 +0000
Message-ID: <302187.c2080317194@nixpkgs.nixlore.dev>
In-Reply-To: <302187@nixpkgs.nixlore.dev>
References: <302187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302187#issuecomment-2080317194
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this package builds but does not work still I receive the error `0328:err:module:import_dll Library libmcfgthread-1.dll (which is needed by L"C:\\windows\\system32\\dxgi.dll")`

Edit: Seems like an issue w/ my build machine's cache, I was able to rebuild and confirm that star citizen at least runs without issue
