From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: many rtkit warnings
Date: Tue, 06 May 2025 16:00:50 +0000
Message-ID: <382076.c2855126721@nixpkgs.nixlore.dev>
In-Reply-To: <382076@nixpkgs.nixlore.dev>
References: <382076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382076#issuecomment-2855126721
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling RTKit may not solve anything though, I have it enabled and in my case it keeps emitting those warnings, although in this case it is a `NoReply` instead of `ServiceUnknown`:
```
mai 06 12:33:51 sora wireplumber[145568]: mod.rt: RTKit error: org.freedesktop.DBus.Error.NoReply
mai 06 12:33:51 sora wireplumber[145568]: mod.rt: RTKit does not give us MinNiceLevel, using 0
mai 06 12:33:51 sora pipewire[145565]: mod.rt: RTKit error: org.freedesktop.DBus.Error.NoReply
mai 06 12:33:51 sora pipewire[145565]: mod.rt: RTKit does not give us MinNiceLevel, using 0
mai 06 12:33:51 sora pipewire-pulse[145567]: mod.rt: RTKit error: org.freedesktop.DBus.Error.NoReply
mai 06 12:33:51 sora pipewire-pulse[145567]: mod.rt: RTKit does not give us MinNiceLevel, using 0
```
