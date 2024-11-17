From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Sun, 17 Nov 2024 18:47:29 +0000
Message-ID: <355416.c2481424899@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2481424899
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this might be GDM at play here. I'm using greetd's initial_session (autologin) with `uwsm start hyprland-uwsm.desktop`. I thought it would process the file and get the required info from it, instead of passing the name verbatim.

@Vladimir-csp could this be implemented? Or should I modify my call?
