From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman: blueman-manager fails to activate via D-BUS
Date: Thu, 18 Jul 2024 14:15:02 +0000
Message-ID: <315173.c2236649515@nixpkgs.nixlore.dev>
In-Reply-To: <315173@nixpkgs.nixlore.dev>
References: <315173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315173#issuecomment-2236649515
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have `hardware.bluetooth.enable = true;` and `services.blueman.enable = true;`, and it works perfectly for me. (I'm using dbus-broker)
