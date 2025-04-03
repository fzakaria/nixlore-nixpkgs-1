From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update solargraph gem and rubyPackages
Date: Thu, 03 Apr 2025 20:05:00 +0000
Message-ID: <395060.c2776802389@nixpkgs.nixlore.dev>
In-Reply-To: <395060@nixpkgs.nixlore.dev>
References: <395060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395060#issuecomment-2776802389
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avrahamappel greetings !

while number of rebuilds is large, rubygems rebuilds pretty quickly and such PR's can go straight to master,

in contrary staging doesn't have hydra running, so any `nixpkgs-review` will require rebuiding everything including `stdenv`
