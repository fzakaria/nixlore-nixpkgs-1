From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opensubdiv on CUDA
Date: Wed, 22 Jan 2025 13:16:35 +0000
Message-ID: <375740.c2607225605@nixpkgs.nixlore.dev>
In-Reply-To: <375740@nixpkgs.nixlore.dev>
References: <375740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375740#issuecomment-2607225605
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

❌❌✅✅✅✅.  Ryzen 7 3700X 8-core. On the first try, I was also building with `-j3 --cores 12`, so below the current `maxBuildCores`. On the first two tries (the failing ones), the machine was fairly busy with other builds. Trying to recreate that situation with `stress-ng --vm-bytes 40G -m 24` didn't get me anywhere, so I'll assume I was /very/ unlucky (though it's possible that this was caused by disk business, which I haven't tested).
