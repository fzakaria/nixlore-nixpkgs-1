From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst-preview: 0.11.2 -> 0.11.4
Date: Thu, 11 Apr 2024 07:24:15 +0000
Message-ID: <302857.c2049078150@nixpkgs.nixlore.dev>
In-Reply-To: <302857@nixpkgs.nixlore.dev>
References: <302857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302857#issuecomment-2049078150
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can I do it myself ?
> 
> You can! Actually i don't know how to update the vscode extension yet 😆

1. Edit `pkgs/applications/editors/vscode/extensions/default.nix`
2. Find `mgt19937.typst-preview`
3. Update the `version` field
4. Remove the `hash` value only (`hash = "";`)
5. Run: `nix build .#vscode-extensions.mgt19937.typst-preview.src`
6. Copy the new hash in the `hash` field
7. Commit/push
