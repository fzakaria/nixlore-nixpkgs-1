From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pprintpp: drop nose dependency
Date: Wed, 31 Jul 2024 18:50:59 +0000
Message-ID: <330705.r2210902353@nixpkgs.nixlore.dev>
In-Reply-To: <330705@nixpkgs.nixlore.dev>
References: <330705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330705#pullrequestreview-2210902353
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Uh, sorry, I completely missed the `nativeCheckInputs = [ pytestCheckHook ]` line last time I looked at the diff since it moved lower down in the file…

Result of `nixpkgs-review pr 330705` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.ward
- python311Packages.ward.dist
- python312Packages.ward
- python312Packages.ward.dist

  26 packages built:

- opshin
- opshin.dist
- python311Packages.audio-metadata
- python311Packages.audio-metadata.dist
- python311Packages.pluthon
- python311Packages.pluthon.dist
- python311Packages.pprintpp
- python311Packages.pprintpp.dist
- python311Packages.pycardano
- python311Packages.pycardano.dist
- python311Packages.tbm-utils
- python311Packages.tbm-utils.dist
- python311Packages.uplc
- python311Packages.uplc.dist
- python312Packages.audio-metadata
- python312Packages.audio-metadata.dist
- python312Packages.pluthon
- python312Packages.pluthon.dist
- python312Packages.pprintpp
- python312Packages.pprintpp.dist
- python312Packages.pycardano
- python312Packages.pycardano.dist
- python312Packages.tbm-utils
- python312Packages.tbm-utils.dist
- python312Packages.uplc
- python312Packages.uplc.dist

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
