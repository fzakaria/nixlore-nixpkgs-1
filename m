From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Fri, 23 Feb 2024 17:50:40 +0000
Message-ID: <290662.c1961750759@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1961750759
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
⋉ systemctl status pcscd 
○ pcscd.service - PC/SC Smart Card Daemon
     Loaded: loaded (/etc/systemd/system/pcscd.service; linked; preset: enabled)
    Drop-In: /nix/store/hr2caavpwfcqzq626r5wk0q7ag6j0nxq-system-units/pcscd.service.d
             └─overrides.conf
     Active: inactive (dead)
TriggeredBy: ● pcscd.socket
       Docs: man:pcscd(8)

```
