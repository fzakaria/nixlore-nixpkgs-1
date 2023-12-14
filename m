From: "dvdkon" <dvdkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Thu, 14 Dec 2023 23:08:00 +0000
Message-ID: <273561.c1856903748@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1856903748
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I need before starting some changes in stable branch is to know what are the compatible options. I was trying to find some compatibility matrix between `python-sip` and `python-pyqt5_sip` but I haven't found any information (https://www.riverbankcomputing.com/ is was not very useful). How did you know which versions are compatible ?

I'm about as confused as you are, so I sent a message to the [PyQt mailing list](https://www.riverbankcomputing.com/mailman/listinfo/pyqt), hopefully someone will clarify.

My guess is that the version of `PyQt5-sip` corresponds to a SIP ABI version. Right now, the latest is v12.14, but we only have `PyQt5-sip` v12.13.0. The latest compatible pair then seem to be SIP v6.7.12 and `PyQt5-sip` v12.13.0.
