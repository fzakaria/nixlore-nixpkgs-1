From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Mon, 02 Jun 2025 20:46:34 +0000
Message-ID: <410404.c2932431723@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2932431723
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also getting

```
default	16:45:06.812344-0400	kernel	Checking in with amfid for DER org.mozilla.firefox
default	16:45:06.813281-0400	kernel	AMFI: /nix/store/0layxsfghr2ff15r9iq2b5a82py03gw7-firefox-bin-139.0.1/Applications/Firefox.app/Contents/MacOS/.firefox-old doesn't have DER entitlements and will not work in a future release
default	16:45:06.830712-0400	amfid	/nix/store/0layxsfghr2ff15r9iq2b5a82py03gw7-firefox-bin-139.0.1/Applications/Firefox.app/Contents/MacOS/.firefox-old not valid: Error Domain=AppleMobileFileIntegrityError Code=-420 "The signature on the file is invalid" UserInfo={NSURL=file:///nix/store/0layxsfghr2ff15r9iq2b5a82py03gw7-firefox-bin-139.0.1/Applications/Firefox.app/Contents/MacOS/.firefox-old, NSLocalizedDescription=The signature on the file is invalid}
default	16:45:06.830926-0400	kernel	AMFI: When validating /nix/store/0layxsfghr2ff15r9iq2b5a82py03gw7-firefox-bin-139.0.1/Applications/Firefox.app/Contents/MacOS/.firefox-old:
  Code has restricted entitlements, but the validation of its code signature failed.
Unsatisfied Entitlements:
default	16:45:06.830935-0400	kernel	mac_vnode_check_signature: /nix/store/0layxsfghr2ff15r9iq2b5a82py03gw7-firefox-bin-139.0.1/Applications/Firefox.app/Contents/MacOS/.firefox-old: code signature validation failed fatally: When validating /nix/store/0layxsfghr2ff15r9iq2b5a82py03gw7-firefox-bin-139.0.1/Applications/Firefox.app/Contents/MacOS/.firefox-old:
  Code has restricted entitlements, but the validation of its code signature failed.
Unsatisfied Entitlements:
default	16:45:06.830986-0400	kernel	proc 29165: load code signature error 4 for file ".firefox-old"

```
