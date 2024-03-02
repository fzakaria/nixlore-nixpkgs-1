From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Modules are missing in Plasma 6
Date: Sat, 02 Mar 2024 08:41:45 +0000
Message-ID: <292665.c1974729889@nixpkgs.nixlore.dev>
In-Reply-To: <292665@nixpkgs.nixlore.dev>
References: <292665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292665#issuecomment-1974729889
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`org.kde.kcoreaddons` should be in `${kdePackages.kcoreaddons}/lib/qt-6/qml`, but I think you have a bigger problem here: `org.kde.plasma.calendar` is no longer a thing.
