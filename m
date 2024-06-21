From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frr: staticd config not working at first startup after boot
Date: Fri, 21 Jun 2024 16:54:38 +0000
Message-ID: <316163.c2183106827@nixpkgs.nixlore.dev>
In-Reply-To: <316163@nixpkgs.nixlore.dev>
References: <316163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316163#issuecomment-2183106827
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigating I don't think this is the case anymore. After reloading zebra the static routed get activated even if configured in static.config. So I think the startup procedure has to be fixed/reworked, or alternatively reworked to use integrated config.
