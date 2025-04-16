From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: add update script; 8.2.100 -> 8.4.0
Date: Wed, 16 Apr 2025 07:50:47 +0000
Message-ID: <398957.c2808709690@nixpkgs.nixlore.dev>
In-Reply-To: <398957@nixpkgs.nixlore.dev>
References: <398957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398957#issuecomment-2808709690
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calibre was already updated to 8.2.100 in #397870.
Regarding the updateScript: I don't see the benefit of `gitUpdater`, could you elaborate a bit @mjoerg? If it is about the `rev-prefix`, the same could be achieved with `--version-regex=^v(.*)$` in `nix-update-script`.
