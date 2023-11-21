From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 14:48:30 +0000
Message-ID: <268746.c1821069383@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1821069383
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The users consume python3Packages.torch which uses magma-cuda-static btw

Yes, if the user is using ``torchWithCuda`` (or ``torch`` with ``config.cudaSupport``) then it uses ``magma-cuda-static``.
This does not account for the user using *just* ``magma-cuda`` or ``magma`` with ``config.cudaSupport = true``.
