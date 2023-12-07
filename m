From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyterhub: not broken on aarch64
Date: Thu, 07 Dec 2023 17:45:36 +0000
Message-ID: <272720.c1845817525@nixpkgs.nixlore.dev>
In-Reply-To: <272720@nixpkgs.nixlore.dev>
References: <272720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272720#issuecomment-1845817525
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.jupyterhub python311Packages.jupyterhub.passthru.tests
