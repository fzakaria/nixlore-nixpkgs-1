From: "jcstryker" <jcstryker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.k3s: autoDeployCharts does not support helm charts sourced using oci protocol
Date: Sun, 04 May 2025 18:54:47 +0000
Message-ID: <404184.c2849365972@nixpkgs.nixlore.dev>
In-Reply-To: <404184@nixpkgs.nixlore.dev>
References: <404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404184#issuecomment-2849365972
X-GitHub-Login: jcstryker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this pattern is supported by the k3s helm controller and upstream helm tool - with some caveats around the value for `repo`

https://github.com/k3s-io/helm-controller/issues/81
https://github.com/helm/helm/issues/10565
