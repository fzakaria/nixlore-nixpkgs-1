From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Add missing rtcsync assertion.
Date: Sat, 18 Nov 2023 17:53:35 +0000
Message-ID: <268335.c1817582746@nixpkgs.nixlore.dev>
In-Reply-To: <268335@nixpkgs.nixlore.dev>
References: <268335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268335#issuecomment-1817582746
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error apply configuration without add `rtcsync`. Check logic needs to be changed.
And remove latest line in `nixos/modules/services/networking/ntp/chrony.nix` file:
```
268335.patch:71: new blank line at EOF.
+
warning: 1 line adds whitespace errors.
```
