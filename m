From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhentai: 0.5.3 -> 0.5.25
Date: Mon, 23 Jun 2025 22:21:19 +0000
Message-ID: <419395.c2998128396@nixpkgs.nixlore.dev>
In-Reply-To: <419395@nixpkgs.nixlore.dev>
References: <419395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419395#issuecomment-2998128396
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone help with the eval pipeline checks? Looks like it doesn't like how I handled the version pinning.
> "error: attribute 'fetchPypi' missing"

Never done version pinning in nixpkgs before. I did it based on how python package overriding is described in the [documentation](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function#overriding-python-packages) at "Overriding Python packages".
