From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydralauncher: init at 3.2.3
Date: Sun, 09 Mar 2025 17:04:25 +0000
Message-ID: <347781.c2708963885@nixpkgs.nixlore.dev>
In-Reply-To: <347781@nixpkgs.nixlore.dev>
References: <347781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347781#issuecomment-2708963885
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This software looks sketchy as hell. I'm against merging this, especially that the PR doesn't add a source build but rather unpacks an appimage. It's also taken from a release not from CI so its trivial to replace it with a backdoored version. From me a strong NAK

The build from releases are made by a GitHub [workflow](https://github.com/hydralauncher/hydra/blob/af2896efc31dbe0eb7fb3dbce8e1d0356dce2a65/.github/workflows/release.yml). The reason I decided to not build it from source is that the package was becoming too complex with many patches just to work around some issues with `cx_Freeze`, `dart-sass`, etc.
