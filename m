From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: disable output buffering
Date: Wed, 03 Jan 2024 20:36:12 +0000
Message-ID: <278223.c1875939324@nixpkgs.nixlore.dev>
In-Reply-To: <278223@nixpkgs.nixlore.dev>
References: <278223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278223#issuecomment-1875939324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone has an idea why this only popped up now? The php.ini file didn't change for a long time and the nextcloud check was only refactored in 28 and the condition very similar to 27.
