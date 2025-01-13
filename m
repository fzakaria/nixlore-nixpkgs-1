From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup systemd service fails to start: Config file has leading content, please remove everything
Date: Mon, 13 Jan 2025 15:05:41 +0000
Message-ID: <373147.c2587354383@nixpkgs.nixlore.dev>
In-Reply-To: <373147@nixpkgs.nixlore.dev>
References: <373147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373147#issuecomment-2587354383
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got it working again. I deleted everything in the config folder. Then reinstalled nextcloud which generated the the files in config again. I also had to follow the solution from here: [Username is already being used](https://help.nextcloud.com/t/the-username-is-already-being-used-after-reinstalling-nextcloud-version-20-0-7-1/108219/9)

Finally it wasn't the nixos module. The state got corrupted somehow. I am glad I got it working again.

Thank you for your help!
