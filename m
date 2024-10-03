From: "chakibchemso" <chakibchemso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Unity Hub] Unity 6 process failing to start.
Date: Thu, 03 Oct 2024 03:02:25 +0000
Message-ID: <346038.c2390407885@nixpkgs.nixlore.dev>
In-Reply-To: <346038@nixpkgs.nixlore.dev>
References: <346038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346038#issuecomment-2390407885
X-GitHub-Login: chakibchemso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- there it is. libharfbuzz.so?!
- [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/harfbuzz/default.nix) one right?
```console
chakibchemso@fishbones ~/U/H/E/6/Editor> /nix/store/a0vj5vg29763ln707gid5smsbsrfign4-unityhub-fhs-env/bin/unityhub-fhs-env ./Unity
./Unity: error while loading shared libraries: libharfbuzz.so.0: cannot open shared object file: No such file or directory
chakibchemso@fishbones ~/U/H/E/6/Editor [127]>
```

- off-topic: but dude, i was wondering if im having a dejavu. it turned out i have [this](https://huantian.dev/blog/unity3d-rider-nixos/) tab opened up in my browser. xd
