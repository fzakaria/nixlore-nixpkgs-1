From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Thu, 22 Aug 2024 00:57:16 +0000
Message-ID: <336077.c2303367150@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2303367150
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve updated the PR with the fix and more precise instructions; please let me know how the migration goes and what you think of the new diff :)

Something I am worried about is that now that we’re setting `PICTRS__SERVER__ADDRESS`, the 0.4 step won’t get `PICTRS__SERVER__ADDR` set. Should we include that variable in the configuration snippet too so that it’s possible to check that the migration worked before bumping the version again?

Unfortunately, I guess this also means that anyone who opted in to upgrading to 0.4 in the past didn’t actually get things upgraded. There’s probably nothing we can do about that; hopefully they at least noticed before the bump to 0.5…
