From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_18 (patch has hash mismatch)
Date: Thu, 13 Feb 2025 13:01:50 +0000
Message-ID: <381739.c2656533491@nixpkgs.nixlore.dev>
In-Reply-To: <381739@nixpkgs.nixlore.dev>
References: <381739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381739#issuecomment-2656533491
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be using `fetchpatch` and not `fetchpatch2` as the later is not stable without `?full_index=1` appended to the url.
