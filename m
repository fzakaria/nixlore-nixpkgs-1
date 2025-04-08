From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Tue, 08 Apr 2025 06:25:37 +0000
Message-ID: <396749.c2785359664@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2785359664
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you verify all of these tags exist, and that they give the same hash? (The first part is easy using the GH API, the second part is rather network-heavy.)

Echoing this. If you cannot assert that you checked that the hashes didn’t change, I would suggest a revert at this point. We’re a month away from 25.05, I don’t think it’s worth the risk.
