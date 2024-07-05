From: "jwetzell" <jwetzell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno tabs show unnecessary scrollbar on Darwin systems making the UI to look bad
Date: Fri, 05 Jul 2024 01:32:31 +0000
Message-ID: <324176.c2209846220@nixpkgs.nixlore.dev>
In-Reply-To: <324176@nixpkgs.nixlore.dev>
References: <324176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324176#issuecomment-2209846220
X-GitHub-Login: jwetzell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue doesn't exist with the prebuilt AppImage on NixOS.
> 
> Also, they forgot to update the package version: we are building from the v1.19.0 tag, but running the binary built from source will say it's 1.18.0 because that's in the [package.json](https://github.com/usebruno/bruno/blob/v1.19.0/packages/bruno-electron/package.json#L2). BUT running the prebuilt AppImage displays the correct 1.19.0 version. Why is the prebuilt and the source so different?

The prebuilt binaries on the `usebruno/bruno` repo are built from a private repo and include features not present in the public repo.
