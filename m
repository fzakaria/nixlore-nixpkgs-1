From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Mon, 04 Aug 2025 21:46:05 +0000
Message-ID: <261522.c3152491941@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-3152491941
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added a note about this to the [Wiki](https://wiki.nixos.org/wiki/NetBox#Plugins). On an unrelated note, could we somehow embed the plugin identifier as an attribute for `settings.PLUGINS` inside the derivations for plugins? Maybe as an extra attribute that's passed through. The module could then automatically add the plugin identifier, based on `services.netbox.plugins`, to the settings for a better UX.

Maybe we could even adjust the nixos module to automatically load the package and add the name to the list of loaded plugins using the nixos option system?
