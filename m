From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: error when opening program: Unsupported environment: not sandboxed
Date: Sun, 23 Feb 2025 20:22:57 +0000
Message-ID: <384555.c2677095787@nixpkgs.nixlore.dev>
In-Reply-To: <384555@nixpkgs.nixlore.dev>
References: <384555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384555#issuecomment-2677095787
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This popup is purely informative, you can get rid of it by overriding `bottles` like so:
```nix
(pkgs.bottles.override { removeWarningPopup = true; })
```

This was added in https://github.com/NixOS/nixpkgs/pull/365397 to be very explicit about this package being unofficial and that any reports should be opened here on `nixpkgs` rather than upstream. You can read the reasoning in the comments of the linked PR.
