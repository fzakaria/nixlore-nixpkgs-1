From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: restart mailman service on failure
Date: Wed, 25 Oct 2023 08:36:41 +0000
Message-ID: <261770.c1778782911@nixpkgs.nixlore.dev>
In-Reply-To: <261770@nixpkgs.nixlore.dev>
References: <261770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261770#issuecomment-1778782911
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not arguing against restarting on failure!  I'd just also like the timeout increased, since we've noticed that sometimes it's not enough, and it makes sense to do it at the same time as making the service restartable, because after that it'll be a lot less noticeable if the service times out.
