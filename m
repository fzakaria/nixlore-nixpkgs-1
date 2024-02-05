From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rabbitmq: prefer 'install' over 'mkdir/chmod/chown'
Date: Mon, 05 Feb 2024 15:58:37 +0000
Message-ID: <284117.c1927321592@nixpkgs.nixlore.dev>
In-Reply-To: <284117@nixpkgs.nixlore.dev>
References: <284117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284117#issuecomment-1927321592
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @turion - rabbitmq package maintainer.

I've renamed the `cookie` option to `unsafeCookie`, without deprecation cycle because nobody should be using this option in a production environment anyway.
