From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Mon, 03 Mar 2025 20:44:32 +0000
Message-ID: <386808.c2695494794@nixpkgs.nixlore.dev>
In-Reply-To: <386808@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#issuecomment-2695494794
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked all (probably) electron apps that have been added since `electron = electron_34-bin` was added.
Here's the list I checked:
- `anytype` (needed keytar fix https://github.com/NixOS/nixpkgs/pull/385029)
- `affine`
- `cherry-studio`
- `ddm`
- `flaci`
- `netron`
- `penpot-desktop`

The UI loaded in all cases.
