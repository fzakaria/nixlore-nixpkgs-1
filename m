From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox (Librewolf) ignores the wrapper settings
Date: Sun, 11 Aug 2024 08:27:02 +0000
Message-ID: <333873.c2282672543@nixpkgs.nixlore.dev>
In-Reply-To: <333873@nixpkgs.nixlore.dev>
References: <333873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333873#issuecomment-2282672543
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to set `services.speechd.enable = false;`, it's enabled by default on graphical setups now.
