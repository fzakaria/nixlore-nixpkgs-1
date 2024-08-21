From: "rsareth" <rsareth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS SSM agent can not get instance credentials when any docker container is running
Date: Wed, 21 Aug 2024 16:33:44 +0000
Message-ID: <330622.c2302513076@nixpkgs.nixlore.dev>
In-Reply-To: <330622@nixpkgs.nixlore.dev>
References: <330622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330622#issuecomment-2302513076
X-GitHub-Login: rsareth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the network by adding in the extraOptions, `--network=host`. Honestly, I don't feel confortable with that. I even created another bridge but I have the same behaviour. Fortunalety for me, I am exploring.
