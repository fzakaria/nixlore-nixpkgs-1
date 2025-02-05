From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Wed, 05 Feb 2025 18:44:41 +0000
Message-ID: <378580.c2637740582@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2637740582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I'd be fine with removing the Amazon ZFS image.

In that case, I'd lose my only entrypoint to test the `make-multi-disk-zfs-image.nix` file easily. We could remove that as well.. but then I wonder whether somebody might use it.
