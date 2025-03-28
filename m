From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Fri, 28 Mar 2025 23:17:20 +0000
Message-ID: <383869.c2762816777@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2762816777
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, I saw dh_strip_nondetrminism command use for Debian system. Don't know if nix has something similar but am not sure. So I was wondering, is there a way to decompress the manpage .1.gz file, use regex to search for the timestamp pattern (using the pattern on the diffoscope), remove it and the recompress applying the gzip -n option that compresses without timestamp. Just wondering out loud.

Will try it though on my local machine and see how it goes. If it doesn't work I will delete and continue my search. 

Please let me know about the guide for building from gitlab. Thanks
