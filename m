From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Mon, 11 Mar 2024 08:02:50 +0000
Message-ID: <292120.r1927123459@nixpkgs.nixlore.dev>
In-Reply-To: <292120@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#pullrequestreview-1927123459
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs. Thanks for the contribution!

Regarding the other reviewer feedback:
* There's currently no consensus to remove `meta = with lib;`
* `finalAttrs` without some usage of said attrs outside of `src` or other FOD-related construct is also contentious
* If we establish consensus, this can be addressed with a treewide change rather than blocking a package PR over it

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
