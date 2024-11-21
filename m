From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Thu, 21 Nov 2024 21:45:52 +0000
Message-ID: <356831.c2492402205@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#issuecomment-2492402205
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question - having to redownload Matlab all over again was something I experienced when I was trying to install extra products. But mpm automatically installs necessary dependencies and doesn't seem to support incremental downloads so I'm not sure whether it would be possible to avoid redownloading Matlab.

[The docs for mpm download](https://www.mathworks.com/help/install/ug/mpmdownload.html#mw_7589a34a-6716-4b21-8d48-56ad7fd9b93a) say "The destination folder must not contain any product files previously downloaded using mpm download. If you specify a folder with existing product files, mpm issues an error."

**Update:** I've checked and it isn't possible to download other software without mpm pulling down Matlab too.
