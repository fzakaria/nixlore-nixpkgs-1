From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-ui-toolkit: 1.3.5100 -> 1.3.5110
Date: Sun, 19 Jan 2025 08:03:31 +0000
Message-ID: <373005.c2600748383@nixpkgs.nixlore.dev>
In-Reply-To: <373005@nixpkgs.nixlore.dev>
References: <373005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373005#issuecomment-2600748383
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it looks like this update broke the aarch64-linux build:
https://hydra.nixos.org/job/nixpkgs/trunk/lomiri.lomiri-ui-toolkit.aarch64-linux
I guess this is the fatal error?  (I don't know; just FYI)
```
Error: apicheck failed
```
