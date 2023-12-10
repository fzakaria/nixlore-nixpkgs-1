From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Sun, 10 Dec 2023 02:04:46 +0000
Message-ID: <272088.c1848833439@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#issuecomment-1848833439
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 3 failures, but i suppose those are to be fixup in follow-up PRs?
* mpvScripts.thumbnail.passthru.tests.scriptName-is-valid
* mpvScripts.simple-mpv-webui.passthru.tests.scriptName-is-valid
* mpvScripts.mpvacious.passthru.tests.scriptName-is-valid
```bash
(
ASD=(
    -A mpvScripts.acompressor.tests
    -A mpvScripts.autocrop.tests
    -A mpvScripts.autodeint.tests
    -A mpvScripts.autoload.tests
    -A mpvScripts.chapterskip.tests
    -A mpvScripts.convert.tests
    -A mpvScripts.inhibit-gnome.tests
    -A mpvScripts.mpris.tests
    -A mpvScripts.mpv-playlistmanager.tests
    -A mpvScripts.mpv-webm.tests
    -A mpvScripts.mpvacious.tests
    -A mpvScripts.quality-menu.tests
    -A mpvScripts.simple-mpv-webui.tests
    -A mpvScripts.sponsorblock.tests
    -A mpvScripts.thumbfast.tests
    -A mpvScripts.thumbnail.tests
    -A mpvScripts.uosc.tests
    -A mpvScripts.visualizer.tests
    -A mpvScripts.vr-reversal.tests
    -A mpvScripts.webtorrent-mpv-hook.tests
    -A mpvScripts.cutter.tests
    -A mpvScripts.seekTo.tests
    -A mpvScripts.blacklistExtensions.tests
)
nom-build nixpkgs/ "${ASD[@]}" --keep-going
)
```
