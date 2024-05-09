From: "lukovdm" <lukovdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca-slicer not starting
Date: Thu, 09 May 2024 11:38:17 +0000
Message-ID: <309310.c2102497550@nixpkgs.nixlore.dev>
In-Reply-To: <309310@nixpkgs.nixlore.dev>
References: <309310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309310#issuecomment-2102497550
X-GitHub-Login: lukovdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but would like to keep running a stable channel for my desktop. However, orca-slicer is only on unstable. How could I fix this.

I tried, overriding the mesa argument to the bambu-studio argument to the version from stable.
`(pkgs.unstable.bambu-studio.override { mesa = pkgs.mesa; })
Now it starts but still is not usable.

![image](https://github.com/NixOS/nixpkgs/assets/3864622/a2dd23c5-6826-43c8-9489-12c51dcfe189)

It still has the following errors in the logs:
```
DRI driver not from this Mesa build ('23.1.9' vs '24.0.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.3')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
Failed to get GBM device
```
