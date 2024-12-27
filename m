From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Fri, 27 Dec 2024 22:03:06 +0000
Message-ID: <367594.c2564058794@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564058794
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with the Darwin platform and don't have access to it. Therefore, I can't provide meaningful comments. However, the information at https://developer.apple.com/documentation/accelerate/blas/ may be relevant.

thanks. we've had this issue with other packages and the solution is to use the nixpkgs default (openblas). mostly cc'd cause this change either needs to move forward or the other one backed out given that darwin is currently broken.

cc: @emilazy
