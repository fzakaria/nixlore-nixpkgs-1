From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Sun, 03 Dec 2023 23:12:39 +0000
Message-ID: <271922.c1837632468@nixpkgs.nixlore.dev>
In-Reply-To: <271922@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#issuecomment-1837632468
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall change seems good, but may need to retarget to staging depending on rebuild count impact?

it hasn't finished yet, but from nixpkgs-review it isn't insanely big:

> 63 packages updated:
> abracadabra activitywatch anki aw-qt beamerpresenter beamerpresenter calibre citra-canary citra-nightly cutter feather focuswriter goldendict-ng haka jami khoj libremines maestral-qt mandown mediaelch mnemosyne nanovna-saver nixos-install-tools normcap olive-editor-unstable onedrivegui ostinato pyside6 pyside6 python3.10-echo python3.10-glueviz python3.10-OpenUSD python3.10-pvextractor python3.10-PyQt6 python3.10-PyQt6_Charts python3.10-PyQt6_WebEngine python3.11-echo python3.11-glueviz python3.11-hydrus python3.11-OpenUSD python3.11-pvextractor python3.11-PyQt6 python3.11-PyQt6_Charts python3.11-PyQt6_WebEngine qmmp qt-full qt3d qtmultimedia qtspeech qutebrowser qzxing retext retool-unstable rpcs3 rz-ghidra smb3-foundry stellarium streamdeck-ui syncplay unbook wireshark-qt yuzu-early-access yuzu-mainline

Happy to retarget if that's preferred
