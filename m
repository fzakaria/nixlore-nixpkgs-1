From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Wed, 18 Jun 2025 23:45:54 +0000
Message-ID: <414510.rc2155727345@nixpkgs.nixlore.dev>
In-Reply-To: <414510.rc2155002272@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev> <414510.rc2155002272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#discussion_r2155727345
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -14,7 +14,6 @@
>    pciutils,
>    pipewire,
>    adwaita-icon-theme,
> -  channel,

Well, if I’m being honest, my opinion is that the amount of weekly nixpkgs breakage one has to put up with to keep a NixOS system updated is off-putting to a lot of potential users, including those very upstream developers that you’d like to see maintaining their packages in nixpkgs. Yeah, I do it, and I’m still here, and I don’t intend to disparage what volunteers do with their time. But since you asked, I’d say it’s worth thinking a bit about whether we can do better, beyond the minimum “obligation”—was it really important to remove the `channel` argument here (and to backport this breaking change to stable)?

I use Firefox Beta myself, and it sounds like you still don’t want `firefox-beta-bin` in nixpkgs, even if hypothetically Mozilla developers were to offer to maintain it.
