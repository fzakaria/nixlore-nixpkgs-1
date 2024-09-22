From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktopToDarwinBundle: prevent `icnsutil` from introducing incompatible code
Date: Sun, 22 Sep 2024 20:11:10 +0000
Message-ID: <343793.r2320914908@nixpkgs.nixlore.dev>
In-Reply-To: <343793@nixpkgs.nixlore.dev>
References: <343793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343793#pullrequestreview-2320914908
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures

- `emojione`, `hackneyed` use `inkscape` in the build, cannot access system appearance on Darwin #343351
- `podman-desktop` has unrelated build issues #343328
- `hikounomizu` has unrelated build issue #343325
- `tijolo` has unrelated build issue #343310
