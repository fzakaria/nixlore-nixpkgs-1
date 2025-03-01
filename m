From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Sat, 01 Mar 2025 15:51:11 +0000
Message-ID: <350097.c2692292259@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2692292259
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw this because I was pinged as part of moderation, but this is a response with my moderation hat explicitly off: this change definitely needs extra care, as "drop your SSH key into /root/.ssh/authorized_keys" has been the intended-ish way of getting access to the Hydra-built aarch64 SD image on headless systems. Breaking that workflow would mean forcing users to build their own images, which we absolutely should not be doing. 

Moderation hat on but sideways so I look like I'm still cool with it: I don't think closing the PR was necessary, or even really justified. We'll probably have more to say after we discuss things internally.
