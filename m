From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 29 Feb 2024 07:23:28 +0000
Message-ID: <282377.c1970552348@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1970552348
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think it is too late to revert this, and with https://github.com/NixOS/nixpkgs/pull/291946 providing a better error message, it should hopefully be less confusing for people who are just now upgrading. I'm going to look into the `environment.etc` situation, but probably not right now, so if someone wants to work on that, feel free to snipe.
