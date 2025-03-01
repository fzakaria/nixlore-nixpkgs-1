From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Sat, 01 Mar 2025 14:24:25 +0000
Message-ID: <385800.c2692257595@nixpkgs.nixlore.dev>
In-Reply-To: <385800@nixpkgs.nixlore.dev>
References: <385800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385800#issuecomment-2692257595
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can change it if you want, though you might want to consider the implications of using a Debian package source. Debian maintainers have a tendency of applying their own patches/tweaks instead of getting them upstreamed (don't think that's really a problem here?). You'd also be dependent on their release/update schedule.
> 
> My repo is just a mirror of the downloaded files, nothing more, nothing less. As for supply-chain security, I don't accept PRs and only update the files manually. Anyway you can verify that the hash of the files match before updating the nix package.

Actually upsteam brach source files and seems to update fast.
There are no compilation problems thanks to the preBuild applied.

I can't trust the Debian repo blindly. If we trusted it in this way, we would make it pull the latest version without version-based checks. 
This is where the Nixos maintainer role comes into play. If the driver is being compiled but is corrupt or has some other problem, it doesn't approve it.

Actually I trust your repo more, I know that you don't accept any edits to the files, and you advocate that the files should remain in their original state.
There is no difference for me. 

Since you are not using the driver at the moment, it will only save you the effort. 
Having the repo in your possession will facilitate your supervision and management

I will not apply the Debian repo update.
