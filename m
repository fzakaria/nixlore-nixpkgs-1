From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Sat, 27 Apr 2024 15:11:41 +0000
Message-ID: <306946.c2080873100@nixpkgs.nixlore.dev>
In-Reply-To: <306946@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#issuecomment-2080873100
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: suggestions: I agree with all of them, I just started by copy-pasting our v5 expression to keep the differences to the currently-maintained to a minimum. I guess this would be a good-enough occasion it modernise it abit...

> also looks like bambootracker fails on darwin due to some warnings-as-errors:

*Arrrgh*, I'll try to fix this upstream when I have time. I remember Fedora opened a similar ticket recently...
