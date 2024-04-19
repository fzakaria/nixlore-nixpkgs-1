From: "TimoVerbrugghe" <TimoVerbrugghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper - ERROR: Request to autoload ... before a user told the service about their session using set_config_dir
Date: Fri, 19 Apr 2024 23:22:34 +0000
Message-ID: <304006.c2067387906@nixpkgs.nixlore.dev>
In-Reply-To: <304006@nixpkgs.nixlore.dev>
References: <304006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304006#issuecomment-2067387906
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @LunNova for the quick response! I've used home-manager in order to run the input-remapper-autoload.desktop file to solve my issue.

I also tried to create an user systemd service that would load the config but there I encountered the same issue as mentioned in my first post, maybe it had to do with autologin... But anyway: doing it through home manager worked.
