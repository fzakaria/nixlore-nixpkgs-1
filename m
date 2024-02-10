From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix x86_64-darwin build
Date: Sat, 10 Feb 2024 13:32:09 +0000
Message-ID: <283514.c1937008535@nixpkgs.nixlore.dev>
In-Reply-To: <283514@nixpkgs.nixlore.dev>
References: <283514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283514#issuecomment-1937008535
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @wegank for the code review. I understand that you would prefer to simplify the synergy package by not allowing `UserNotifications` framework to be optional. Is my understanding correct?

I have implemented your suggested changes on my branch and will test them on Monday (only then do I have access to my synergy setup). I assume it is then preferred to roll all changes into one commit before merging?
