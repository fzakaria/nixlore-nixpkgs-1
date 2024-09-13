From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Fri, 13 Sep 2024 06:20:16 +0000
Message-ID: <338485.c2348123681@nixpkgs.nixlore.dev>
In-Reply-To: <338485@nixpkgs.nixlore.dev>
References: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485#issuecomment-2348123681
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a bit of digging and it may be possible with a systemd option ambientCapabilities and might be more suited to the service module.

This is the proper way to go, especially considering syncthing has a NixOS module and virtually everyone runs it as a systemd service.
