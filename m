From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.154.05 -> 550.54.14
Date: Fri, 23 Feb 2024 18:18:23 +0000
Message-ID: <290938.c1961787895@nixpkgs.nixlore.dev>
In-Reply-To: <290938@nixpkgs.nixlore.dev>
References: <290938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290938#issuecomment-1961787895
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why production ? is not latest instead ? Production is not use to avoid bug with some card ?

Because 'production' refers to the release branch published by nvidia: https://www.nvidia.com/en-us/drivers/unix/
If you need to stay on a specific version to avoid bugs, you will need to pin the driver with `nvidiaPackages.mkDriver`/
