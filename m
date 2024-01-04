From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Thu, 04 Jan 2024 20:58:57 +0000
Message-ID: <262462.c1877752266@nixpkgs.nixlore.dev>
In-Reply-To: <262462@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#issuecomment-1877752266
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I used to do on arch symlink th theme I want to use from /usr/share/.../themes
To .local/share/themes
And yeah that's enough obv after allowing flatpaks to read
.local/share/themes directory

it seems just installing the package isn't enough in nixos or home-manager since I have no idea where are the themes even stored
Also since well I don't mean make it by default but having the option would just be nice

Also so adding icon packs to .local/share/icons manually isn't gonna pass them ??
Even with this pull request
