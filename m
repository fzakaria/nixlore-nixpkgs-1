From: "Izumemori" <Izumemori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Mon, 19 May 2025 10:24:13 +0000
Message-ID: <408631.c2890486869@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2890486869
X-GitHub-Login: Izumemori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's not critical to your system working, could you try to comment out the mount in your config, switch to 25.05 and mount the volume manually via `mount`? Maybe it's unhappy with one of the mount options or with the drive itself. Should be easier to debug that way.
