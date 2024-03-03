From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Modules are missing in Plasma 6
Date: Sun, 03 Mar 2024 11:45:53 +0000
Message-ID: <292665.c1975132948@nixpkgs.nixlore.dev>
In-Reply-To: <292665@nixpkgs.nixlore.dev>
References: <292665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292665#issuecomment-1975132948
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats the same what happened by me. This error is from the removed module "org.kde.plasma.calender" as @K900 mentioned here:
> `org.kde.kcoreaddons` should be in `${kdePackages.kcoreaddons}/lib/qt-6/qml`, but I think you have a bigger problem here: `org.kde.plasma.calendar` is no longer a thing.

The other repo I mentioned has the "kcoreaddons" problem. Maybe you can try this as well?
