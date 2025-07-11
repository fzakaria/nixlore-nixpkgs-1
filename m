From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change xserver package
Date: Fri, 11 Jul 2025 21:51:42 +0000
Message-ID: <419940.c3063966582@nixpkgs.nixlore.dev>
In-Reply-To: <419940@nixpkgs.nixlore.dev>
References: <419940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419940#issuecomment-3063966582
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that different xorg forks might have different ABIs (as is the case with the "fork" in question) we can't just have a single package option for this. I think overlays as suggested by @06kellyjac are the way to go if you really want to run anything other than upstream xorg (and its modules).
