From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptDES: fix build with gcc14
Date: Sun, 29 Dec 2024 23:15:28 +0000
Message-ID: <369129.c2564863310@nixpkgs.nixlore.dev>
In-Reply-To: <369129@nixpkgs.nixlore.dev>
References: <369129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369129#issuecomment-2564863310
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - the number of rebuilds is not that high as I thought. This could probably go to `master` as well. `nixpkgs-review` told me about several thousands of packages. I probably misread the output.
