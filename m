From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Modules are missing in Plasma 6
Date: Sat, 02 Mar 2024 07:46:25 +0000
Message-ID: <292665.c1974670678@nixpkgs.nixlore.dev>
In-Reply-To: <292665@nixpkgs.nixlore.dev>
References: <292665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292665#issuecomment-1974670678
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to set `QML2_IMPORT_PATH` to be able to discover your dependencies.
