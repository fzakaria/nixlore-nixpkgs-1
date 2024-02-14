From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Wed, 14 Feb 2024 22:34:51 +0000
Message-ID: <287497.c1944854313@nixpkgs.nixlore.dev>
In-Reply-To: <287497@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#issuecomment-1944854313
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If I change the code, is there some way for me to test if it builds on Darwin?
> 
> Push a commit and fetch it as a patch.
> 
> ```nix
> patches = [
>   # Maybe fix build on Darwin
>   # Remove when version > 1.2.2.1
>   (fetchpatch {
>     url = "https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/commit/fbecc454871c79add00ff35d363b262d543cd2ed.patch";
>     hash = "";
>   })
> ];
> ```
> 
> (replace with the commit's rev, fill in hash based on the hash mismatch error)

Hi, I can't really figure out how this works. I added your code to my `.nix`-file and changed it accordingly, but it complains `error: undefined variable 'fetchpatch'`. What do I need to change for this to work? I can't seem to find any documentation about this
![grafik](https://github.com/NixOS/nixpkgs/assets/132921300/71d531ff-a265-4c64-9b36-482d6a39e412)
