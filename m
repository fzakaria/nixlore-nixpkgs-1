From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lime3ds
Date: Mon, 06 Jan 2025 21:44:53 +0000
Message-ID: <370978.c2573981737@nixpkgs.nixlore.dev>
In-Reply-To: <370978@nixpkgs.nixlore.dev>
References: <370978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370978#issuecomment-2573981737
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be caused by boost being upgraded to 1.86. Applying this patch has fixed the issue for me: https://github.com/Tatsh/tatsh-overlay/commit/f27c3f3d90c8e39e2149bd03fd82bdbfd8273e8e
