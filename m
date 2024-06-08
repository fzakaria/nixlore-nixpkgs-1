From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Sat, 08 Jun 2024 23:03:25 +0000
Message-ID: <318210.c2156218427@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2156218427
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for responding. The issue persists after I've tried `rm -rf ~/.local/share/MuseScore` and `rm -rf ~/.cache/appimage-run` and everything else (reinstalling MuseScore, Muse Sounds Manager, reinstalling all combinations of Muse Sounds) again to confirm that this is not an isolated incident.

Additionally, I've compared the logs of both the AppImage version and the `nixpkgs-unstable` version. Most of both outputs are identical (apart from some timestamp-dependent data), but these lines only show up on the `nixpkgs-unstable` version:
```
05:56:23.772 | ERROR | main_thread     | MuseSamplerLibHandler::init | Could not init lib
05:56:23.772 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
05:56:23.773 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
05:56:23.773 | ERROR | main_thread     | MuseSamplerResolver::doInit | Incompatible MuseSampler library; ignoring
```

If necessary, please let me know how I can provide any more information.
