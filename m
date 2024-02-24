From: "milomg" <milomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoof: init at 2.0.4
Date: Sat, 24 Feb 2024 23:39:33 +0000
Message-ID: <285855.c1962758380@nixpkgs.nixlore.dev>
In-Reply-To: <285855@nixpkgs.nixlore.dev>
References: <285855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285855#issuecomment-1962758380
X-GitHub-Login: milomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing on Darwin, `spoof randomize en0` seemed to work for me, but I can test again with sandboxing. 

I wonder if the issue above is related to https://github.com/feross/spoof/issues/41
