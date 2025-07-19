From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Sat, 19 Jul 2025 17:54:15 +0000
Message-ID: <341414.c3092482932@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-3092482932
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't get it. If that's the case, what's wrong with @pbsds's suggestion from [#341414 (comment)](https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2347350000)

To reduce the likelihood of conflicts in mime parameters. This is an alternative method of managing mime types, which allows you to specify the minimum required for the site to work.
