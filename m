From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Mon, 19 Jan 2026 09:03:49 +0000
Message-ID: <409986.c3767211382@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-3767211382
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I see, all these fixes stopped working in 25.11.

Worked for me after running `rm -rf ~/.cache/ksycoca*` followed by `kbuildsycoca6`
