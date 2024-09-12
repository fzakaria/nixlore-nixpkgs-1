From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 12 Sep 2024 19:23:15 +0000
Message-ID: <341414.c2347070607@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2347070607
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A common use case I see is that one would like to keep the default mime-types, but add one or two additional file types.

Add another parameter `addMimeTypes`? Or the ability to specify to use `null` for `defaultMimeTypes`?
