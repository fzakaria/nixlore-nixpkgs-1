From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Tue, 25 Jun 2024 16:04:27 +0000
Message-ID: <322000.c2189359215@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2189359215
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> A proper solution might be replacing the use of `pam_env` in `environment.sessionVariables` with systemd [environment generators](https://www.freedesktop.org/software/systemd/man/latest/systemd.environment-generator.html). That way, services would have the environment variables without needing to import anything.

Thanks for this, I'll need to get an idea on how to do this though, would love pointers from the systemd team!
