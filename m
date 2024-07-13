From: "martin-frbg" <martin-frbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Sat, 13 Jul 2024 15:06:33 +0000
Message-ID: <325673.c2226946264@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2226946264
X-GitHub-Login: martin-frbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, sorry - had to add "- json" after the "- html" in the searx/settings.yml file in the /nix/store tree (there were two instances of this file, in the site-packages for python-3.11 and 3.12, I changed them both to be on the safe side. I'm sure there is a better way but I'm grossly unfamiliar with both nix and webui/llama)
