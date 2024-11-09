From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sat, 09 Nov 2024 01:02:01 +0000
Message-ID: <347651.c2465956536@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2465956536
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ooh, this is a thing?
Do you have documentation how this works/what this does? I wasn't able to find it in the readme.

`man systemd.special`. 

`background.slice` is canonical, `background-graphical.slice` is uwsm-specific (nested in `background.slice` because of name, dashes have special meaning), it also receives deactivation actions.

It's totally optional.
