From: "ThePinkUnicorn6" <ThePinkUnicorn6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Tue, 27 Feb 2024 22:04:24 +0000
Message-ID: <290662.c1967699520@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1967699520
X-GitHub-Login: ThePinkUnicorn6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into a similar issue, I have a fido2 usb which I should be able to authenticate a login, but it is not working with firefox or firefox-nightly (installed using [the overlay](https://github.com/mozilla/nixpkgs-mozilla)).
When using [https://webauthn.bin.coffee/](https://webauthn.bin.coffee/) on chromium it works without issue, but when it is used on firefox it requests the pin as it should, then requests the button press, but when pressed it gives this error.
```
Contacting token... please perform your verification gesture (e.g., touch it, or plug it in)

Got error:
NotAllowedError: The request is not allowed by the user agent or the platform in the current context, possibly because the user denied permission.

Failures: 1 TODOs: 0
```
When doing this on an EndevourOS install it had no issues, but booting into a NixOS plasma live usb and trying it, it still gave the error.
