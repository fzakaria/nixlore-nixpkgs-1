From: "ALEX11BR" <ALEX11BR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] themechanger: 0.12.0 -> 0.12.1
Date: Fri, 21 Feb 2025 21:41:54 +0000
Message-ID: <383257.c2675606085@nixpkgs.nixlore.dev>
In-Reply-To: <383257@nixpkgs.nixlore.dev>
References: <383257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383257#issuecomment-2675606085
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I explicitly added all the packages that provide schemas used by ThemeChanger as buildInputs:
- `cinnamon-gsettings-overrides`
- `gnome.nixos-gsettings-overrides`
- `mate-desktop` and `mate-settings-daemon` (the mate gsettings overrides package provides gnome schemas, not mate ones)

I tried as much as possible to pick the gsettings-overrides to minimize the unnecessary dependencies pulled by ThemeChanger.
If picking the regular DE packages is more appropiate, then they can be used as dependencies instead of the gsettings-overrides.
