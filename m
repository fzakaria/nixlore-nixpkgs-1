From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentofu: plugins not found due to missing registry override
Date: Fri, 26 Jul 2024 22:08:23 +0000
Message-ID: <283015.c2253573079@nixpkgs.nixlore.dev>
In-Reply-To: <283015@nixpkgs.nixlore.dev>
References: <283015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283015#issuecomment-2253573079
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround is to specify the full path of the plugin, e.g. `source = "registry.terraform.io/hashicorp/nomad"`.

Does not seem to work anymore. Due to the aforementioned T&Cs, OpenTofu seem to be forcing the providers to their own registry. https://github.com/opentofu/opentofu/issues/1478
