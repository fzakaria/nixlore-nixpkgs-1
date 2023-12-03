From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add package option for v2raya so it can use the xray package
Date: Sun, 03 Dec 2023 06:09:56 +0000
Message-ID: <271818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271818
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently some features in v2raya depend on the xray core, but v2ray has been baked in without an option to change the package. There should be an option for the package that defaults to v2ray, but can be set to xray. Using an overlay doesn't work, it looks for loyalsoldier.dat file in the wrong location for some reason, and it's a bit complicated

### Steps to reproduce

Try adding a reality server, it won't work because it's not aware of the protocol, it needs the xray core to work

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271818
