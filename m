From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 07:10:30 +0000
Message-ID: <322586.c2190978943@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2190978943
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python311Packages` issue was actually due to a much older commit, as I can't see this issue when I'm trying to compile it now.

Instead, I get this error similar to [this](https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2185472893).

Even though the issue is not related to `python311Packages.flax` anymore, it still exists for `python312Packages.flax`, and the package isn't marked broken either.
