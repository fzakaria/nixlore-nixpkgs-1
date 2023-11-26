From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Sun, 26 Nov 2023 23:33:48 +0000
Message-ID: <269790.c1826938668@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1826938668
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any error output? Is the error new or did you use spotify before already? If so, wild guess would be dropping the cache (e.g. `mv ~/.cache/spotify ~/.cache/spotify.bak` to not throw it away if that wasn't the problem)

I've reverted to the nixos-23.05 channel, as it works there. So whatever broke was between 23.05 and current unstable. I'll give it another try when 23.11 is out; if it works then we can probably close this as something which will just fix itself by the time unstable is in a stable channel.
