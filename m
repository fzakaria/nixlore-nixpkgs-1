From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2025-03-03
Date: Fri, 07 Mar 2025 16:06:14 +0000
Message-ID: <386892.c2706843668@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892#issuecomment-2706843668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this broke the tests of google-resumable-media, which just expect brotli support 🤦‍♂️

No, their CI explicitly installs brotli: https://github.com/googleapis/google-resumable-media-python/blob/09951e9ede6c50a10034bdf2d4f0f6fa88ad90e0/noxfile.py#L44
