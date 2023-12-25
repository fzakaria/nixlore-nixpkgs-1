From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl edit` uses GNU `nano`
Date: Mon, 25 Dec 2023 23:22:22 +0000
Message-ID: <276778.c1869149346@nixpkgs.nixlore.dev>
In-Reply-To: <276778@nixpkgs.nixlore.dev>
References: <276778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276778#issuecomment-1869149346
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely not something that should be done by default. Even opting in is somewhat questionable IMO, as just about anything can set envvars...
