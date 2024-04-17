From: "Sheemap" <Sheemap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.58.2
Date: Wed, 17 Apr 2024 03:04:48 +0000
Message-ID: <304464.c2060262030@nixpkgs.nixlore.dev>
In-Reply-To: <304464@nixpkgs.nixlore.dev>
References: <304464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304464#issuecomment-2060262030
X-GitHub-Login: Sheemap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This application has an auto update feature, where it calls back home to Github to check for an update. It opens a dialog asking if the user wants to update.

This is crashing the program for me, I suspect its due to my Nvidia graphics card, but I'm not 100% sure. I'd like to disable the update prompt, since its not really useful for nixpkgs anyway.

Is that something that would need to be done upstream with a config change or so? Or are there any patterns that already exist around disabling automated updates? If so, I would appreciate if someone could point me in the right direction, or give some advice. Thanks!
