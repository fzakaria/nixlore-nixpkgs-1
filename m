From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju NixOS module should support ACME
Date: Mon, 04 Nov 2024 20:19:21 +0000
Message-ID: <353554.c2455623239@nixpkgs.nixlore.dev>
In-Reply-To: <353554@nixpkgs.nixlore.dev>
References: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554#issuecomment-2455623239
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, I'm not currently using the ACME nixos module but IIRC the perms should be acme:acme by default: https://search.nixos.org/options?channel=unstable&show=security.acme.defaults.group&from=0&size=50&sort=relevance&type=packages&query=acme+group
With acme:nginx I think no service except nginx would be able to access the certs. there might be some other issue in your config...
(in any case this isn't really relevant to the soju module)
