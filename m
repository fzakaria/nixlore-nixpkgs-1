From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dex module assumes local postgresql
Date: Fri, 20 Oct 2023 23:01:32 +0000
Message-ID: <262151.c1773489798@nixpkgs.nixlore.dev>
In-Reply-To: <262151@nixpkgs.nixlore.dev>
References: <262151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262151#issuecomment-1773489798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe just make `systemd.services.dex.after` and `systemd.services.dex.BindPaths` configurable settings?

You can overwrite them with system.services....

> And add a `local_postgres` setting that sets the defaults?

Yeah, that would also be an option.
