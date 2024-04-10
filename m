From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainstem: init at 2.10.5
Date: Wed, 10 Apr 2024 09:10:41 +0000
Message-ID: <302833.c2046978245@nixpkgs.nixlore.dev>
In-Reply-To: <302833@nixpkgs.nixlore.dev>
References: <302833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302833#issuecomment-2046978245
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the irrelevant nits section:

> I'd use `nixfmt-rfc-style` (because why not)

I have `nixpkgs-fmt` in my editor currently still. If there's a tree-wide policy in place, it'll probably be reformatted anyways.

> and I'd generally write `"''${!outputDev}"` (`Bin`, `Doc`, `Lib`) instead of `$dev` (etc) so the phases are agnostic of `outputs`. Obviously it doesn't matter in this PR, but I think it's a reasonable default

There's 58 files in nixpkgs containing `outputDev`, and 182 containing `$dev/include` alone. I personally prefer to stick with the other style.
