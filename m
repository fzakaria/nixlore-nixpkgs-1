From: "RemcoSchrijver" <RemcoSchrijver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: LocalAI
Date: Thu, 30 Nov 2023 07:45:31 +0000
Message-ID: <269582.c1833257696@nixpkgs.nixlore.dev>
In-Reply-To: <269582@nixpkgs.nixlore.dev>
References: <269582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269582#issuecomment-1833257696
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses a large amount of dependencies as well as many different quantized models. So it might be a good start to first take stock of which are already supported. For now a work around would be to use the docker image.
