From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluedevil-wizard coredumps when trying to connect to airpods
Date: Sat, 28 Oct 2023 10:10:21 +0000
Message-ID: <263935.c1783768248@nixpkgs.nixlore.dev>
In-Reply-To: <263935@nixpkgs.nixlore.dev>
References: <263935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263935#issuecomment-1783768248
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That error is likely unrelated and is a Qt bug that has been fixed in nixos-unstable (and the upcoming 23.11). I'd probably look at the logs for BlueZ and Pulseaudio or Pipewire (whichever you're using).

So should I close this? Especially because there is a workaround?
