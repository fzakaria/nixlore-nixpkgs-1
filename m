From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot mount bcachefs from lvm raid0 device
Date: Tue, 21 May 2024 13:18:37 +0000
Message-ID: <313350.c2122620646@nixpkgs.nixlore.dev>
In-Reply-To: <313350@nixpkgs.nixlore.dev>
References: <313350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313350#issuecomment-2122620646
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the patch doesn't make a difference, _but_ that's ok because just building it from master at [kentoverstreet/bcachefs-tools](https://github.com/koverstreet/bcachefs-tools/tree/master) works fine. If I was a betting man I'd guess the issue is fixed by one of the udev-related commits from 7 May. It also gets rid of all the annoying warnings about not finding bcachefs superblocks as it walks the device tree.

Thanks for the pointers, I guess this will be fixed once nixpkgs gets bcachefs-tools 1.7.1?
