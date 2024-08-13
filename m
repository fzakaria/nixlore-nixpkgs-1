From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Tue, 13 Aug 2024 19:47:41 +0000
Message-ID: <334459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update SDRplay API version to 3.15.2 and add udev-rules file to package.
Adds support for RSP1B and RSPdx R2.

Thew new SDRplay distributable has the udev-rules embedded inside the install script instead of a seperate file as it used to.

## Things done

Updated the version to 3.15.2.
Added a `writeText` to add the udev rules file manually.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334459
base-commit: 94bf536ca041f278581f1f35244c94ceb56add71
