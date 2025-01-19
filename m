From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: baudline can't download src
Date: Sun, 19 Jan 2025 13:30:34 +0000
Message-ID: <360199.c2600862878@nixpkgs.nixlore.dev>
In-Reply-To: <360199@nixpkgs.nixlore.dev>
References: <360199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360199#issuecomment-2600862878
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked upstream, and their own download links are broken. Go to https://www.baudline.com/download.html and try clicking on any of those 1.08 package URLs and they're all 404 not found.

Someone could ask upstream to fix that, and/or we upgrade to the 1.09 version(?): `The new baudline 1.09 is available via a subscription model and site license.`

(This is way down low on my TODO list.)
