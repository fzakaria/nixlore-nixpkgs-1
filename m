From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Fri, 14 Jun 2024 12:23:38 +0000
Message-ID: <319809.c2167912680@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2167912680
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should really nuke that stupid service. Just disable `sound.enable`, it doesn't actually do anything useful.
