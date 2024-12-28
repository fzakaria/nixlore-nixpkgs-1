From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 1.34.2 -> 1.37.0
Date: Sat, 28 Dec 2024 16:37:47 +0000
Message-ID: <364971.c2564376113@nixpkgs.nixlore.dev>
In-Reply-To: <364971@nixpkgs.nixlore.dev>
References: <364971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364971#issuecomment-2564376113
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew where did you get that Mesa GBM error message? I don't get it in either the terminal I launch bruno from or in the electron console. I've followed your issue a little and read it was a hardware misconfiguration or using mixed channels.

> Are you using NixOS stable?

Yes (though I'm using nvidia drivers from a previous nixos-unstable version as it is broken for kernel >=6.12)

https://github.com/NixOS/nixpkgs/pull/364971#issuecomment-2558456356 is fixed by disabling telemetry. It's a bit controversial upstream (https://github.com/usebruno/bruno/issues/337), if anyone needs telemetry we can add an option later. 

Bruno works, but it still reports version v1.36.0 instead of v1.37.0, most likely they forgot to update it, it has happened before.

![2024-12-28_17-36](https://github.com/user-attachments/assets/6b5fc857-81c8-4125-958a-b3f0c298eaea)
