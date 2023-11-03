From: "sburris0" <sburris0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Fri, 03 Nov 2023 04:34:53 +0000
Message-ID: <265128.c1791883339@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-1791883339
X-GitHub-Login: sburris0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does work as expected in that case
```
[nix-shell:~]$ pw-jack reaper
jack: created client
jack: non-realtime threads
jack: activated client
jack: deactivated client
jack: close client
```
