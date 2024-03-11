From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid UI causes service to not listen
Date: Mon, 11 Mar 2024 12:00:47 +0000
Message-ID: <294949.c1988279361@nixpkgs.nixlore.dev>
In-Reply-To: <294949@nixpkgs.nixlore.dev>
References: <294949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294949#issuecomment-1988279361
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand, that's a warning not to run the WayDroid container service before running nixos-generate-config. If you do that it will add extra mount-points that will get picked-up by the later. Running nixos-generate-config will not protect you from anything, if you've run the container service on the LiveCD, you should try stopping it, I don't recall if that unmounts WayDroid's mount-points. If that doesn't work you can try `umount`-ing them by hand or rebooting.
