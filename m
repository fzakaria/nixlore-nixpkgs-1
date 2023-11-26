From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlpath: mark as broken
Date: Sun, 26 Nov 2023 16:51:25 +0000
Message-ID: <270193.c1826833592@nixpkgs.nixlore.dev>
In-Reply-To: <270193@nixpkgs.nixlore.dev>
References: <270193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270193#issuecomment-1826833592
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi: Since you are listed as the maintainer of this package:

@Nebucatnetzer proved on his local machine that these errors could be fixed if we would downgrade the `ruamel.yaml` dependency by overriding its version and fetching hash in the Nix package definition. We discussed this approach with @delroth, but it didn't seem worth the packaging headache to us. But if you're interested in doing so, that would also be an option.
