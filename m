From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: autosubsync
Date: Sun, 22 Jun 2025 11:06:58 +0000
Message-ID: <418949.c2994125802@nixpkgs.nixlore.dev>
In-Reply-To: <418949@nixpkgs.nixlore.dev>
References: <418949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418949#issuecomment-2994125802
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, ffsubsync removed the `future` dependency in upstream commit [95d526b5](https://github.com/smacke/ffsubsync/commit/95d526b5e62a3825152397f4c958b34e89e2b08c). We should update our dependencies accordingly.
