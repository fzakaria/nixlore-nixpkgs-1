From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Reformat all nix blocks in markdown files
Date: Thu, 28 Mar 2024 15:13:41 +0000
Message-ID: <299694.c2025468234@nixpkgs.nixlore.dev>
In-Reply-To: <299694@nixpkgs.nixlore.dev>
References: <299694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299694#issuecomment-2025468234
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice work! If you'd be up for the challenge, we could also check the generated .md files. I thought of those that are generated from nixdoc from doc-comments ( [here](https://github.com/NixOS/nixpkgs/blob/master/doc/doc-support/lib-function-docs.nix) ) This would ensure doc-comments that declare nix examples would actually evaluate. But i feel like this has some overlap with the doc-tester idea. And didn't look into its details yet.
