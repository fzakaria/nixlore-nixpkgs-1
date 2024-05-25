From: "yVieta" <yVieta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Sat, 25 May 2024 13:38:01 +0000
Message-ID: <314355.c2131271539@nixpkgs.nixlore.dev>
In-Reply-To: <314355@nixpkgs.nixlore.dev>
References: <314355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314355#issuecomment-2131271539
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good idea! Are you sure `pname` is safe to use this way, though? I'd rather extract the info from texlive.tlpdb.

All Texlive packages are on  https://ctan.org. Each package has their own url. Forinstance tex-math has https://ctan.org/pkg/tex-math. They also include all information about the package. This can also help packagers to find the correct license.
