From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 28 Dec 2024 15:19:23 +0000
Message-ID: <368739.c2564360540@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564360540
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep here is the runs

```
[Kihsir@NixOS:~]$ btrfs filesystem df /
Data, single: total=19.47GiB, used=15.37GiB
System, DUP: total=8.00MiB, used=16.00KiB
Metadata, DUP: total=1.26GiB, used=1.20GiB
GlobalReserve, single: total=54.12MiB, used=0.00B
```

```
[Kihsir@NixOS:~]$ btrfs filesystem df /home
Data, single: total=56.01GiB, used=53.10GiB
System, DUP: total=8.00MiB, used=16.00KiB
Metadata, DUP: total=1.56GiB, used=619.45MiB
GlobalReserve, single: total=91.94MiB, used=0.00B
```

In both the above commands i don't seem to find anything unusual as well @7c6f434c 

Btw i think the tag `0.kind: bug` is still supposed to be kept since there's more possibility of a bug than a question being asked, since i can simply reinstall nixos over my system again if needed be.. (But again i don't know much of the guidelines)
