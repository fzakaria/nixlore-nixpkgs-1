From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update solargraph gem and rubyPackages
Date: Thu, 03 Apr 2025 17:32:50 +0000
Message-ID: <395060.c2776490679@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060#issuecomment-2776490679
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I get that. The outputs added together is only 500 MB or so, but the full closure is probably huge as it references to some big stuff (emacs for example). It took a hefty 1 hours 20 mins on my laptop (on power saving though), as there's a bunch of C++ and rust to be compiled for the reverse deps.

But I digress. Judging from your reply everything is working as intended?
