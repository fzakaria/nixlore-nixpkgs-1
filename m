From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sat, 10 Feb 2024 00:18:43 +0000
Message-ID: <287512.r1873351431@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#pullrequestreview-1873351431
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probebly also include a
```
imports = [(mkRenamedOptionModule [ "services" "fwupd" "enableTestRemote" ] [ "services" "fwupd" "daemonSettings" "TestDevices" ])];
```
