From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clipgrab: segmentation fault
Date: Sat, 24 May 2025 10:50:23 +0000
Message-ID: <410391.c2906768412@nixpkgs.nixlore.dev>
In-Reply-To: <410391@nixpkgs.nixlore.dev>
References: <410391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410391#issuecomment-2906768412
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see. From your report, it looked like the program was crashing at start, but, I did some more testing – it is crashing specifically when trying to download a YouTube video.
