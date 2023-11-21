From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: use StateDirectory to ensure creation
Date: Tue, 21 Nov 2023 08:38:47 +0000
Message-ID: <268506.c1820463190@nixpkgs.nixlore.dev>
In-Reply-To: <268506@nixpkgs.nixlore.dev>
References: <268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268506#issuecomment-1820463190
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I don't know if you are interested in further changes on this, but I've discovered that the default virus database for clamav is poor and they recommend another program to actually update definitions.
I'm packaging [it](https://github.com/NixOS/nixpkgs/pull/268905) and will most likely be making some updates to this module to enable that additional updater (no breaking changes planned though).
let me know if you are interested in the folllowup PRs (no worries if you are busy of course).
