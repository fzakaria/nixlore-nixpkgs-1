From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remote journal requires gnutls to accept `--trust`
Date: Thu, 12 Sep 2024 22:03:10 +0000
Message-ID: <297870.c2347323207@nixpkgs.nixlore.dev>
In-Reply-To: <297870@nixpkgs.nixlore.dev>
References: <297870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297870#issuecomment-2347323207
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> selectively enable gnutls for those who need it (and for our VM test)

I like this. I would not have thought that `withRemote` would link with gnutls.
