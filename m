From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Secure admin API
Date: Tue, 11 Mar 2025 18:35:23 +0000
Message-ID: <389016.c2715361141@nixpkgs.nixlore.dev>
In-Reply-To: <389016@nixpkgs.nixlore.dev>
References: <389016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389016#issuecomment-2715361141
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like a easy fix

adding an admin option and setting to "off" by default
and let users choose where admin interfaces to bind if they really want it

it was never a problem for me since i set `admin off ` in `globalConfig`
