From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: broken on sway
Date: Tue, 07 Jan 2025 13:11:46 +0000
Message-ID: <371475.c2575265395@nixpkgs.nixlore.dev>
In-Reply-To: <371475@nixpkgs.nixlore.dev>
References: <371475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371475#issuecomment-2575265395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Sharing website from a browser on phone should open the website on the browser of the nixos system, but results in: `Unable to detect a web browser to launch [url]` in the journal.
> *

The source of the error is https://github.com/KDE/android-qt5-qtbase/blob/ed6ee1b2eea1e0c07bea3c18cee74ffbdc231465/src/platformsupport/services/genericunix/qgenericunixservices.cpp#L133

You probably don't have a browser or xdg-open mentioned here https://github.com/KDE/android-qt5-qtbase/blob/ed6ee1b2eea1e0c07bea3c18cee74ffbdc231465/src/platformsupport/services/genericunix/qgenericunixservices.cpp#L75-L78 installed
