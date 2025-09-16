From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uhk-agent: fails to launch with NIXOS_OZONE_WL (wayland arguments)
Date: Tue, 16 Sep 2025 14:44:52 +0000
Message-ID: <423634.c3299110490@nixpkgs.nixlore.dev>
In-Reply-To: <423634@nixpkgs.nixlore.dev>
References: <423634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423634#issuecomment-3299110490
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having issues where the uhk-agent wouldn't actually start, but the status code was `0`. Super frustrating.

In the end I nuked the `~/.config/uhk-agent` dir and ran the following, which got the uhk-agent app to finally show up again:

```
chmod u+w -R ~/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/
```
