From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 31 Jan 2025 07:37:56 +0000
Message-ID: <368739.c2626491711@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2626491711
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OMG..
O... M... G...
120Gib minimum..
It's unfathomable!
Your /nix is twice as big as my /home partition
120Gib for `/nix`! crazy!
I was wrong to say i was giving a lot of storage to `/nix ` when it was a mere `27Gib`
You have to have a server or an extremely high-end PC to use this way.

Anyway,
yes the balance fails too with the same error which I had previously

And IDK how but the storage for /nix is suddenly full so like I showed in the previous command I had previously tried to do 
sudo nix-collect-garbage -d for multiple times
and the error continued to be the same with some long messages which i didn't copy and at the end showing
`error: committing transaction: database or disk is full, database or disk is full (in '/nix/var/nix/db/db.sqlite')`
Which when closed the terminal suddenly filled up my /nix storage for some reason.

Here is the 
```
btrfs fi df /nix
Data, single: total=24.94GiB, used=24.94GiB
System, DUP: total=32.00MiB, used=16.00KiB
Metadata, DUP: total=1.00GiB, used=863.95MiB
GlobalReserve, single: total=61.20MiB, used=0.00B
```
