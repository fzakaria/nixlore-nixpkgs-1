From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert --set to --prefix to enable custom R and Python locations
Date: Tue, 17 Jun 2025 10:21:54 +0000
Message-ID: <416671.c2979805620@nixpkgs.nixlore.dev>
In-Reply-To: <416671@nixpkgs.nixlore.dev>
References: <416671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416671#issuecomment-2979805620
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also just use --set-default instead.
Don't know why I didn't use it in my original PR.

--prefix is almost certainly wrong to keep.
