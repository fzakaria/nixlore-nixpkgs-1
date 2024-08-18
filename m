From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 18:11:14 +0000
Message-ID: <335625.c2295345711@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2295345711
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can still consider coming up with a strategy that allows `uwsm` to _see_ the packages in the `session` directory but this is something that can be done later on without changing the options. 👍

UWSM could read from a config file in /etc, but @Vladimir-csp should make that call.
