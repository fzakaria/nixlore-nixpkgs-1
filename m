From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.dirigera_platform: init at 2.6.4
Date: Sun, 24 Nov 2024 23:53:02 +0000
Message-ID: <350542.c2496398181@nixpkgs.nixlore.dev>
In-Reply-To: <350542@nixpkgs.nixlore.dev>
References: <350542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350542#issuecomment-2496398181
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, version `2.9.2`. I've taken the dirigera path out of the systemd service running home assistant

```
> cat /nix/store/40kk25aj960xh2mj5xmc0i87z08alvkp-python3.12-dirigera-1.2.1/nix-support/propagated-build-inputs
/nix/store/xq8y47ncc2bmb287wswaxv2vxzzmg3r8-python3.12-pydantic-2.9.2 /nix/store/hzx37lg2l7km3v2bwz1cajgb845b0rsh-python3.12-requests-2.32.3 /nix/store/k0bx08rcf2ilf875xkp14iiblrg8cxf1-python3.12-websocket-client-1.8.0 /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7
```
