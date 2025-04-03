From: "avrahamappel" <avrahamappel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update solargraph gem and rubyPackages
Date: Thu, 03 Apr 2025 16:56:23 +0000
Message-ID: <395060.c2776413622@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060#issuecomment-2776413622
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dtomvan.

I fixed `iconv` and`taglib-ruby`, and deleted `libv8` as it was meant to be removed from nixpkgs (which is probably why you didn't find a build for it, got added back mistakenly as it was left in the Gemfile).

As for `ovirt-engine-sdk`, I figured if it's failing on master this probably isn't the time and place to fix it.

I am unable to run the full `nixpkgs-review` as all my machines are either behind corporate firewalls or have too little disk space, but I confirmed that the above packages work as applicable (on aarch-darwin)
