From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Wed, 09 Jul 2025 08:06:35 +0000
Message-ID: <418299.r3000494392@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#pullrequestreview-3000494392
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As it stands I can't give my approval for this package because unfortunately it is architecture dependent.

As discussed: [here](https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-3019230015) and [here](https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-3026067629)

The correct way to move forward with this package is to provide hashes for every supported architecture.
