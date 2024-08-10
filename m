From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus cannot create new instances
Date: Sat, 10 Aug 2024 17:56:44 +0000
Message-ID: <333293.c2282227333@nixpkgs.nixlore.dev>
In-Reply-To: <333293@nixpkgs.nixlore.dev>
References: <333293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333293#issuecomment-2282227333
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think the incus or lxd modules have any state version conditions and shouldn’t store anything in /etc.

Clearly some state is on your system or you have an incompatibility with something that has changed in Incus. I know there has been some changes to the user mapping stuff, but am not sure how to tell you to proceed troubleshooting. 

You could try starting a support thread in https://discuss.linuxcontainers.org/
