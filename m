From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/navidrome: add user/group options, ensure dirs exist/are valid & format changes
Date: Wed, 28 Feb 2024 06:32:04 +0000
Message-ID: <288687.c1968321450@nixpkgs.nixlore.dev>
In-Reply-To: <288687@nixpkgs.nixlore.dev>
References: <288687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288687#issuecomment-1968321450
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For readability and as per the guidelines, please split the commits so that 1 commit corresponds to a logical change - i.e. reformatting should be a separate commit from the functionality changes

removal of `with lib;` and `lib.mdDoc` are non functional right? as they should make zero difference to the result? ( well not zero ig since its skipping an alias? not sure how that works internally lol )
those + misc formatting changes to one commit,
adding user/group options, removal of `apply` in the `settings` option, and using `lib.getExe` in another?
I think I misinterpret "1 commit corresponds to a logical change", wouldnt that mean a change as small as moving to use `lib.getExe` would be its own commit?
