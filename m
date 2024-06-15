From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Sat, 15 Jun 2024 15:02:08 +0000
Message-ID: <320073.c2169850038@nixpkgs.nixlore.dev>
In-Reply-To: <320073@nixpkgs.nixlore.dev>
References: <320073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320073#issuecomment-2169850038
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Please elaborate - there does not seem to be any actual build failure here.
What's the _actual_ error? 
Are you sure your build machine has enough resources? A browser build is pretty demanding and can take even multiple hours on low-to-mid-end machines.

Can you please also post the _complete_ derivation log, as obtained using `nix log`?
