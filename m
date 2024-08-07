From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Wed, 07 Aug 2024 18:25:53 +0000
Message-ID: <332350.c2274071378@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2274071378
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since im using a legacy driver package, i assume that can't be updated, right ?

At the moment `470.256.02` is the latest release for the 470xx branch.

According to nvidia the kepler GPUs are [still supported until the end of september](https://nvidia.custhelp.com/app/answers/detail/a_id/5202), so there might be a last official 470.xx release, but after that we'll need to use community-sourced patches to maintain support.

> Critical security updates will be available on systems utilizing desktop Kepler-series GPUs through September 2024.
