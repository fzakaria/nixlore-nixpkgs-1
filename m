From: "mjgallag" <mjgallag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Wed, 29 Nov 2023 23:53:37 +0000
Message-ID: <265354.c1832881488@nixpkgs.nixlore.dev>
In-Reply-To: <265354@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#issuecomment-1832881488
X-GitHub-Login: mjgallag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@selfuryon I don't think it's necessary to change the name of the binary too, as an example see [`kubernetes-helm`](https://github.com/NixOS/nixpkgs/blob/63074ef47177bb7304cba1c7deca987739af0383/pkgs/applications/networking/cluster/helm/default.nix) which still uses the binary name `helm`.
