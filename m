From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Mon, 08 Jul 2024 20:06:08 +0000
Message-ID: <325391.c2215138555@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2215138555
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a simple config to repro? Seems like `services.mealie.enable = true;` wasn't enough

edit: nvm, my issue was due to https://github.com/mealie-recipes/mealie/issues/3852
