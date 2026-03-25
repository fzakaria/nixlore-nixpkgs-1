From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit-framework: msfdb init fails with 'cannot load such file -- rspec/core'
Date: Wed, 25 Mar 2026 00:36:30 +0000
Message-ID: <388825.c4122352693@nixpkgs.nixlore.dev>
In-Reply-To: <388825@nixpkgs.nixlore.dev>
References: <388825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388825#issuecomment-4122352693
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest unstable being: `6.4.106`
since commit: https://github.com/NixOS/nixpkgs/commit/5a94f6b14b8a5aa24b0b2020f81edc68ee6d2d17

https://github.com/user-attachments/assets/0923ed54-88f9-49b9-a029-723ce0bfa196

https://github.com/user-attachments/assets/ab2a95c1-d2ce-4a78-8d8b-643601b56261

I am getting one weird case where the last version on my system still persists for some reason i delete it because it was reported to be inside my nix-profile
```
➜  which brave
/run/current-system/sw/bin/brave

➜  which msfvenom
/home/masrkai/.nix-profile/bin/msfvenom
```
this was the fix and now i got into the new version,
```
nix-env -e metasploit-framework
```
I honestly don't install anything on my system one by one i am a civil nixos user that uses the `/etc/nixos` directory  so idk how was that ever in there anyway moving on

https://github.com/user-attachments/assets/246a30e7-c9a6-421d-ae49-724e5ffb7d17

can confirm it worked and this is no longer an issue

https://github.com/user-attachments/assets/be5e619d-811a-4230-983e-73b83370328b

it took me a while to debug it but thank you @Letgamer for nudging me to try the newer version
