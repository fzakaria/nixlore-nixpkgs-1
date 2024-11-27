From: "cderv" <cderv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Wed, 27 Nov 2024 18:11:07 +0000
Message-ID: <349444.c2504524419@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2504524419
X-GitHub-Login: cderv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Been using quarto for 3 years and I don't have any other tool which so frequently breaks, because of deno :(

As it has been mentioned in this thread, a quarto version is supposed to be working with a specific deno version that Quarto installer bundles. Any other packaging of Quarto that use another Deno version, especially a newer version will most likely have issues due to deno updates being quite prone to breaking change. 

In this specific case shared, Deno 2 is used, and it is a major update of Deno. Latest quarto version (1.6) is still adapted for Deno 1, with the 1.46.3 version. Major version are usually full of breaking change and it requires some more adaptations than supporting a minor version update.
