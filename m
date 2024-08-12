From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specialisation: limit the allowed characters in specialisation names
Date: Mon, 12 Aug 2024 11:32:44 +0000
Message-ID: <333952.c2283726788@nixpkgs.nixlore.dev>
In-Reply-To: <333952@nixpkgs.nixlore.dev>
References: <333952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333952#issuecomment-2283726788
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dashes in specialisation names cause issues when installing the boot loader entries

Looks like we might want to convert these to underscores.
