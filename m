From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ondsel: init at 2024.1.0
Date: Thu, 23 May 2024 21:31:08 +0000
Message-ID: <292995.c2128051431@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995#issuecomment-2128051431
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @b-eyselein @adrianinsaval I've added the branding and defaults and now the UI looks as expected 🥳 !
> 
> Not sure how to add the additional addons though, maybe someone can help out. Is it only the first run wizard from [here](https://github.com/Ondsel-Development/FreeCAD-Bundle/blob/458e637ab6bbceeb5fa7ab8faabb987a329ae9c4/conda/scripts/install_addons.py#L26) ?

it apparently first installs firstrun, and then installs everything under it — https://github.com/Ondsel-Development/Ondsel-FirstRun/blob/main/mods.json
