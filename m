From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch-cargo-{tarball,vendor}: make cargoRoot argument explicit
Date: Tue, 03 Dec 2024 13:06:18 +0000
Message-ID: <361437.c2514510664@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437#issuecomment-2514510664
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that removing everything from inside the `{ }` can be horrible, and that's why I still listed a few things in `fetchCargoVendor`.
However, everything I listed in the `{ }` was explicitly removed with `removeAttrs`.
I think this pattern is an improvement over listing everything.

Also, I'm using `// args'` instead of `args' //` to force the code to be explicit about what names are special.
