From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.vobject: 0.9.7 -> 0.9.8
Date: Sat, 02 Nov 2024 18:40:47 +0000
Message-ID: <353145.c2453089699@nixpkgs.nixlore.dev>
In-Reply-To: <353145@nixpkgs.nixlore.dev>
References: <353145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353145#issuecomment-2453089699
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 353145` at 21d6e5c7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 1 package marked as broken and skipped:

- syncall

  :x: 6 packages failed to build:

- odoo15
- odoo16
- odoo17
- radicale2 <https://gist.github.com/natsukium/55e2c7b8b3995af4c69fcaa3cca249d5>
- weblate <https://gist.github.com/natsukium/e0fc3a6137a447a06b3fbb92b7cbeb6d>
- weblate.static <https://gist.github.com/natsukium/6c51ba48a6f59a1599796143a2de2b0c>

  :white_check_mark: 40 packages built:

- aerc
- calendar-cli
- carddav-util
- errands
- etesync-dav
- gcalcli
- gtg
- home-assistant-component-tests.caldav
- khard
- lbdb
- mailman-web
- odoo
- paperless-ngx
- pretalx
- pretalx.static
- pretix
- python311Packages.caldav
- python311Packages.django-ckeditor
- python311Packages.django-extensions
- python311Packages.django-hierarkey
- python311Packages.etesync
- python311Packages.radicale-infcloud
- python311Packages.translate-toolkit
- python311Packages.translation-finder
- python311Packages.vobject
- python311Packages.weblate-language-data
- python312Packages.caldav
- python312Packages.django-ckeditor
- python312Packages.django-extensions
- python312Packages.django-hierarkey
- python312Packages.etesync
- python312Packages.radicale-infcloud
- python312Packages.translate-toolkit
- python312Packages.translation-finder
- python312Packages.vobject
- python312Packages.weblate-language-data
- radicale
- vcs_query
- visidata
- xandikos

--------

Result of `nixpkgs-review pr 353145` at 21d6e5c7 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 2 packages marked as broken and skipped:

- etesync-dav
- syncall

  :x: 12 packages failed to build:

- calendar-cli
- errands
- paperless-ngx
- python311Packages.caldav <https://gist.github.com/natsukium/1790c79944d4cd3e1f538598b617170a>
- python311Packages.translate-toolkit <https://gist.github.com/natsukium/f9cb598d6e8e502d4571b24041a519c4>
- python311Packages.translation-finder
- python311Packages.weblate-language-data
- python312Packages.caldav <https://gist.github.com/natsukium/4957e51effb25ff5946e23026413dbac>
- python312Packages.translate-toolkit <https://gist.github.com/natsukium/f7489220d2453aaedda8aaa122cc5b0c>
- python312Packages.translation-finder
- python312Packages.weblate-language-data
- radicale2 <https://gist.github.com/natsukium/d4b561a930617d3cf310ca57b203aeca>

  :white_check_mark: 21 packages built:

- aerc
- carddav-util
- gcalcli
- khard
- lbdb
- python311Packages.django-ckeditor
- python311Packages.django-extensions
- python311Packages.django-hierarkey
- python311Packages.etesync
- python311Packages.radicale-infcloud
- python311Packages.vobject
- python312Packages.django-ckeditor
- python312Packages.django-extensions
- python312Packages.django-hierarkey
- python312Packages.etesync
- python312Packages.radicale-infcloud
- python312Packages.vobject
- radicale
- vcs_query
- visidata
- xandikos
