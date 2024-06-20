From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb
Date: Thu, 20 Jun 2024 16:37:51 +0000
Message-ID: <321226.c2181112587@nixpkgs.nixlore.dev>
In-Reply-To: <321226@nixpkgs.nixlore.dev>
References: <321226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321226#issuecomment-2181112587
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the outcome of this was essentially that MongoDB needs a stupidly beefy machine to build. I can't really do anything about that because we refuse to build unfree (though redistributable) packages in Hydra (i.e. they don't land on cache.nixos.org). Not really sure what the fix here is.
