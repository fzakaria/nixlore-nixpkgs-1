From: "NotNite" <NotNite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon package will break on next release due to change to yarn lockfile v2
Date: Fri, 02 Feb 2024 00:19:32 +0000
Message-ID: <277697.c1922543713@nixpkgs.nixlore.dev>
In-Reply-To: <277697@nixpkgs.nixlore.dev>
References: <277697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277697#issuecomment-1922543713
X-GitHub-Login: NotNite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're a lifesaver! I went with the lockfile workaround, and after crashing WSL twice (lol) I've been able to deploy the latest commit of [Chuckya](https://github.com/TheEssem/mastodon) (a glitch-soc fork) for my instance. Of course, I'm treating this as a temporary hack. Thank you so much!
