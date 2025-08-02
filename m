From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Sat, 02 Aug 2025 09:21:43 +0000
Message-ID: <370710.c3146386570@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3146386570
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I finally got most thing working, except auto ejecting.

ARM doesn't have privileges to unmount with my module currently, as I'm not sure how exactly I could do that in a secure way. For my drive, ejecting usually works via a SCSI command (ARM still prints that error message, but the drive is ejected anyway), except when the drive is still busy spinning down, which is an upstream issue afaik. I assume that there are non-SCSI drives which have to be unmounted to be ejected, if you're aware of how I could grant unmount privileges specifically for that one drive,  please let me know.
