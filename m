From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.proxy-py: fix hash
Date: Tue, 29 Oct 2024 15:45:06 +0000
Message-ID: <352087.c2444663529@nixpkgs.nixlore.dev>
In-Reply-To: <352087@nixpkgs.nixlore.dev>
References: <352087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352087#issuecomment-2444663529
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`scikit-image` is not failing on `master` and Hydra [builds](https://hydra.nixos.org/eval/1809647?filter=scikit-image&compare=1809642&full=) are passing as well.
