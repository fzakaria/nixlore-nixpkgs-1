From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Thu, 14 Dec 2023 19:23:36 +0000
Message-ID: <273561.c1856447745@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1856447745
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvdkon , update of `pyqt5_sip` was merged to `python-updates` branch and will hopefully appear in master soon.

I am not sure what is the best approach to fix QGIS in stable `nixos-23.11` branch. Backporting of `pyqt5_sip` 12.13.0 can cause regressions for other packages (or maybe it will fix bunch of packages, we really don't know). 

What I need before starting some changes in stable branch is to know what are the compatible options. I was trying to find some compatibility matrix between `python-sip` and `python-pyqt5_sip` but I haven't found any information (https://www.riverbankcomputing.com/ is was not very useful). How did you know which versions are compatible ?
