From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentofu: plugins not found due to missing registry override
Date: Tue, 23 Jan 2024 14:01:32 +0000
Message-ID: <283015.c1906122165@nixpkgs.nixlore.dev>
In-Reply-To: <283015@nixpkgs.nixlore.dev>
References: <283015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283015#issuecomment-1906122165
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround is to specify the full path of the plugin, e.g. `source = "registry.terraform.io/hashicorp/nomad"`.

Then I would propose this as a solution (instead of just a workaround).
