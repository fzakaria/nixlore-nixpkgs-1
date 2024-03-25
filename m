From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is not possible to remove / disable Modem Manager
Date: Mon, 25 Mar 2024 00:38:11 +0000
Message-ID: <298741.c2017021272@nixpkgs.nixlore.dev>
In-Reply-To: <298741@nixpkgs.nixlore.dev>
References: <298741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298741#issuecomment-2017021272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently is possible to stop the service but is not possible to disable it. More details below

You should set `networking.networkmanager.enable = false`.
