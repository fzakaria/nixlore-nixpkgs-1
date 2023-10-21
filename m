From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: make validation check a non blocking process
Date: Sat, 21 Oct 2023 09:12:19 +0000
Message-ID: <262388.c1773727486@nixpkgs.nixlore.dev>
In-Reply-To: <262388@nixpkgs.nixlore.dev>
References: <262388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262388#issuecomment-1773727486
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's enabled by default, but can be disabled (and display a message to the user).

In some situations such discrepancies may happen, have a look at the issue I opened on the project `grumphp-shim`.

Fortunately, such things won't break the build and that's the reason why I made it optional, but enabled by default.
