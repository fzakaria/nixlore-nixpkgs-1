From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/signald, signald, signaldctl, purple-signald: drop
Date: Sat, 17 May 2025 13:45:53 +0000
Message-ID: <407959.c2888404821@nixpkgs.nixlore.dev>
In-Reply-To: <407959@nixpkgs.nixlore.dev>
References: <407959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407959#issuecomment-2888404821
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I effectively stopped using it when mautrix-signal was in the process of switching over to libsignal.
The problem was that it took quite a while back then for the proejct to keep up with upstream signal changes (at one time my phone was stolen and I couldn't re-login on the replacement device because of that).

Also, I'm not sure if that has changed, but the gradle fod used to be a _major_ pain to maintain.

So if this hasn't changed and nobody is willing to take over, I think it's perfectly reasonable.
