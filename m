From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add test for specialisations
Date: Thu, 22 May 2025 16:53:46 +0000
Message-ID: <409535.c2901944651@nixpkgs.nixlore.dev>
In-Reply-To: <409535@nixpkgs.nixlore.dev>
References: <409535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409535#issuecomment-2901944651
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409535`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15192229792

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- limine.passthru.tests.secureBoot

  :white_check_mark: 7 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi
