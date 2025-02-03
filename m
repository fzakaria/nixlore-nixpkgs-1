From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Mon, 03 Feb 2025 10:47:38 +0000
Message-ID: <376590.c2630590573@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2630590573
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, not sure if we should touch the `fetchgit`-based FOD, since it might cause the FOD hash to change in rare cases. (Though, those probably would have failed before, thus I don't think it would be a problem now) (But if we decided against this fix later, we'd have some hash breakages).
