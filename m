From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluedevil-wizard coredumps when trying to connect to airpods
Date: Sat, 28 Oct 2023 09:57:32 +0000
Message-ID: <263935.c1783765532@nixpkgs.nixlore.dev>
In-Reply-To: <263935@nixpkgs.nixlore.dev>
References: <263935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263935#issuecomment-1783765532
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error is likely unrelated and is a Qt bug that has been fixed in nixos-unstable (and the upcoming 23.11). I'd probably look at the logs for BlueZ and Pulseaudio or Pipewire (whichever you're using).
