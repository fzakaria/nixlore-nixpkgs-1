From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Sat, 21 Dec 2024 13:59:57 +0000
Message-ID: <261522.c2558130108@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-2558130108
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a note about this to the [Wiki](https://wiki.nixos.org/wiki/NetBox#Plugins). On an unrelated note, could we somehow embed the plugin identifier as an attribute for `settings.PLUGINS` inside the derivations for plugins? Maybe as an extra attribute that's passed through. The module could then automatically add the plugin identifier, based on `services.netbox.plugins`, to the settings for a better UX.
