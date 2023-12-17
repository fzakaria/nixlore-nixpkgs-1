From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Sun, 17 Dec 2023 16:07:56 +0000
Message-ID: <269580.c1859211902@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1859211902
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>we only need to exclude it from the bcachefs patchset.

I had no idea we could exclude individual files/folders in the patch! Thanks!

>Did you ask Kent to rebase his tree for the newest stable

I have not. To be frank I have a hard time seeing Kent making a bcachefs release just for 6.5.13 when his main focus is on 6.7 and 6.8.

>This is a filesystem, we are not in the development phase of bcachefs anymore, this will be used by people, so please be considerate of this.

Yes, I agree. I was merely reiterating *why* I was so insistent on replacing linux_testing_bcachefs with linux_testing ASAP.
The maintenance part of that concern should be fixed now that ``excludes`` has been made apparent.
