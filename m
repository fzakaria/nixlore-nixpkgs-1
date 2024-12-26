From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {ecwolf,lzwolf}: fix build with gcc-14, cleanup
Date: Thu, 26 Dec 2024 18:25:44 +0000
Message-ID: <368178.c2563008582@nixpkgs.nixlore.dev>
In-Reply-To: <368178@nixpkgs.nixlore.dev>
References: <368178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368178#issuecomment-2563008582
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked that `lzwolf` launches on `x86_64-linux`:

![image](https://github.com/user-attachments/assets/9310b873-f876-4b41-96cf-80eadd24bdac)

Though in the long run I think we should consider dropping `lzwolf`, as it seems abandoned: https://beta.wolf3d.net/engines/LZWolf.

> Unfortunately, LZWolf's development has been discontinued as of the 5th of March, 2023. The engine is still a fantastic source port for the building of mods, with a lot of cool features to take advantage of, but will not be following ECWolf to a 1.4 release.

Now it's pretty easy to get it working, but further breakages will be harder to fix and continuing to carry downstream patches is always a burden.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368178`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ecwolf
- lzwolf
