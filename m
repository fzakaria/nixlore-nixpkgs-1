From: "vetsin" <vetsin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxcnc
Date: Tue, 06 May 2025 00:52:42 +0000
Message-ID: <376539.c2852866412@nixpkgs.nixlore.dev>
In-Reply-To: <376539@nixpkgs.nixlore.dev>
References: <376539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376539#issuecomment-2852866412
X-GitHub-Login: vetsin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real problem is it needs readline5 for the gpl2 license, and that was dropped in https://github.com/NixOS/nixpkgs/pull/161080
