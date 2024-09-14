From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Sat, 14 Sep 2024 07:24:23 +0000
Message-ID: <340196.c2350890067@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2350890067
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here with Brave version 1.69.162 from unstable 

```
❯ brave
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[0914/092126.405725:ERROR:process_memory_range.cc(75)] read out of range
...
```

Edit: According to this post over at Signal Desktop https://github.com/signalapp/Signal-Desktop/issues/6855#issuecomment-2118305464

Someone fixed the error by removing old Mesa drivers. Mentioned here:

https://dev1galaxy.org/viewtopic.php?pid=46495#p46495

I wonder if there is something similar going on for us :thinking: 

Edit2: There is also this post on a Debian bug tracker, which seems to confirm the direction this being an issue with Mesa

https://lists.debian.org/debian-x/2024/05/msg00010.html

Assuming all this is the same issue of course.
