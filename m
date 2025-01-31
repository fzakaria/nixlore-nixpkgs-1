From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 31 Jan 2025 08:44:37 +0000
Message-ID: <368739.c2626663761@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2626663761
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And my maximum is 190GiB or something. But yeah I have a lot of junk installed.
> 
> I have lived with NixOS on a 32GiB USB drive (this includes both /home and /nix etc.) too at some point… Before running out of warranty and replacing the HDD with a more reliable model.

RIGHT!
I totally forgot about this, I can install `nixos/arch` linux on my Friend's USB stick of 128Gib too.
Thx for indirectly reminding, i can finally make him use `arch`
I learn a lot from your setup/past experience every time.

> High-end is not a single dimension. To a mediocre-or-better system, you can add RAM, you can add storage. OK, my laptop was high-end-ish a few years before I bought it used (the CPU model is like 15 years old now), so I could extend RAM to 32GiB, but a large SSD or HDD can be installed into a lot of hulls.

lot of hulls?

> I wonder if its writing a transaction tried to overwrite too many blocks so that CoW filled up the space. Or maybe it was write-ahead log that got big?

I understand CoW taking up space and trying to overwrite other blocks but shouldn't it also clear it out when the error occurs?
I don't know about the write-ahead log unfortunately, is it stored somewhere in `/nix`?
 
> Anyway, I guess grow/GC/balance/shrink cycle could help you now. But yes, it's annoying, no contest on that.

I wanted to ask on whether i can simply delete the sqlite file but since my system is already in a state where storage is full and also you stating it needs the grow/gc/balance/shrink cycle, i will assume its pointless to delete it now when doing grow/gc/balance/shrink cycle fixes the system anyway.
