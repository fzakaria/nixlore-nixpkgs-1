From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Thu, 02 Jan 2025 11:16:00 +0000
Message-ID: <281377.c2567616539@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-2567616539
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,

I'm having pywalfox also fail to work after moving from Arch Linux. I use the librewolf browser as I did on arch, and I was using 2.8.0rc1 like I did there as well.

It seems to install just fine as shown here:

```
Using executable path: /nix/store/djix9cnscraack2iawpindz9lfj27mdy-pywalfox-native-2.7.4/bin/pywalfox
Successfully removed manifest at: /home/faaris/.librewolf/native-messaging-hosts/pywalfox.json
Copied manifest to: /home/faaris/.librewolf/native-messaging-hosts/pywalfox.json
Set executable path in manifest to: /nix/store/djix9cnscraack2iawpindz9lfj27mdy-pywalfox-native-2.7.4/bin/pywalfox
```

however this isn't version 2.8.0rc1 (I'm on unstable so it should be, right?)
and it also fails to fetch pywal colours with the error `Fetch failed: You are not connected to the Pywalfox daemon`

If I use a nixpkgs overlay like so I explained here to bump it to 2.8.0rc1 (https://github.com/Frewacom/pywalfox/issues/68#issuecomment-2567601729) is still fails to work with the error shown there. Am I doing something wrong?
