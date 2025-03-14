From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kotatogram-desktop
Date: Fri, 14 Mar 2025 07:49:54 +0000
Message-ID: <389751.c2723892855@nixpkgs.nixlore.dev>
In-Reply-To: <389751@nixpkgs.nixlore.dev>
References: <389751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389751#issuecomment-2723892855
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like you have omitted the most relevant part of the log, can you provide full log?

ah ok, it seems tg_owt seems to be failing 
```
tg_owt> Running phase: patchPhase
tg_owt> applying patch /nix/store/nignc10cx6ad00l07va7vjb61zn53vfa-tg_owt-pipewire-1.4.patch
tg_owt> can't find file to patch at input line 3
tg_owt> Perhaps you used the wrong -p or --strip option?
tg_owt> The text leading up to this was:
tg_owt> --------------------------
tg_owt> |--- a/src/modules/video_capture/linux/pipewire_session.cc
tg_owt> |+++ b/src/modules/video_capture/linux/pipewire_session.cc
tg_owt> --------------------------
tg_owt> File to patch:
tg_owt> Skip this patch? [y]
tg_owt> Skipping patch.
tg_owt> 2 out of 2 hunks ignored
```
