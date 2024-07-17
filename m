From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix wayland option
Date: Wed, 17 Jul 2024 18:35:33 +0000
Message-ID: <317457.c2233995225@nixpkgs.nixlore.dev>
In-Reply-To: <317457@nixpkgs.nixlore.dev>
References: <317457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317457#issuecomment-2233995225
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa @rawkode @pitkling Here was [the review](https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1478367044) where @SuperSandro2000 had recommended to just use the `package` option (without a separate `wayland` option), and we had worked towards removing it. Was there a reason to go back the other direction with this?

Should we have just removed the `wayland` option (and all references to it), since it is already [configured to use the `package` option](https://github.com/rawkode/nixpkgs/blob/f13e08ac0e6964fc0087987b08ffc05a979fa548/nixos/modules/services/desktops/espanso.nix#L23)?
