From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Thu, 22 May 2025 07:31:28 +0000
Message-ID: <384974.c2900200920@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2900200920
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [compared all changes between the Servarr fork and upstream](https://github.com/FFmpeg/FFmpeg/compare/release/5.1...Servarr:FFmpeg:5.1-servarr) and it seems that only two patches are missing (I didn't check for Windows only patches) :

https://github.com/FFmpeg/FFmpeg/commit/7841b39b63188e6c7386c709b66b927790dc2208
https://github.com/FFmpeg/FFmpeg/commit/e9230b4c9027435dd402a68833f144643a3df43a

Why not submit them to upstream so it can work without patching ?

The other patches have already a fix upstream it would seem:
https://github.com/FFmpeg/FFmpeg/commit/96ed043afa44d468ff3629095f90d391450c4e60
https://github.com/FFmpeg/FFmpeg/commit/a4e5b946332dd625affd0e259eb787575e5c32f2
https://github.com/FFmpeg/FFmpeg/commit/98a4699216fbc3a4e382ba6a10026eab39b5214e
