From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Thu, 15 Feb 2024 09:43:07 +0000
Message-ID: <288926.c1945711500@nixpkgs.nixlore.dev>
In-Reply-To: <288926@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#issuecomment-1945711500
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great, I wanted something like this just a couple of days ago!

Another thing that I think is missing is an option to say "please ignore any `firewall.allowed*` settings because I will define a custom policy", right now I use `lib.mkForce [ ]` to reset these but still keep the automatic boilerplate code to accept established connections and do logging for refused connections and such.
