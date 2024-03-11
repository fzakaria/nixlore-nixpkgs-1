From: "adrianinsaval" <adrianinsaval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ondsel: init at 2024.1.0
Date: Mon, 11 Mar 2024 11:48:35 +0000
Message-ID: <292995.c1988258512@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995#issuecomment-1988258512
X-GitHub-Login: adrianinsaval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also add the additional addons:
https://github.com/Ondsel-Development/FreeCAD-Bundle/blob/main/conda%2Flinux%2Fcreate_bundle.sh#L33-L34
https://github.com/Ondsel-Development/FreeCAD-Bundle/blob/main/conda/scripts/install_addons.py

With the additional dependencies for Ondsel-Lens:
https://github.com/Ondsel-Development/FreeCAD-Bundle/blob/458e637ab6bbceeb5fa7ab8faabb987a329ae9c4/conda/linux/create_bundle.sh#L15
