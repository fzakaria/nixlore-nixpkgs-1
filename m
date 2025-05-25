From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Sun, 25 May 2025 16:39:44 +0000
Message-ID: <407742.c2907933528@nixpkgs.nixlore.dev>
In-Reply-To: <407742@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#issuecomment-2907933528
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like you applied a lot of things we previously discussed in the docs. This is a lot for me to take in, but I think @K900 already tested the deployment, which is a good indicator that this already very close.

I've also tested the deployment on my side, and it appears that meet is broken...

@K900: do you have any problems with OIDC (such as redirecting to OIDC when logged out to connect whereas the room has already been created) and livekit (it sometimes takes a while to connect to livekit)?
If not, what is your configuration?

Edit: I think it is the version of meet that is broken and the main branch does not appear to be broken.
