From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.25.3 -> 0.25.4
Date: Fri, 27 Jun 2025 02:33:42 +0000
Message-ID: <407912.c3011163833@nixpkgs.nixlore.dev>
In-Reply-To: <407912@nixpkgs.nixlore.dev>
References: <407912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407912#issuecomment-3011163833
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can attest that webUI support indeed works on this version (it was broken on 25.05). However, the webUI used to produce both .js and .wasm files to the lib folder. Something changed in the upstream such that the .js file is not included anymore. Looking at the upstream repository, it seems to use different build instructions: [tree-sitter/tree-sitter@`master`/.github/workflows/build.yml#L194-L204](https://github.com/tree-sitter/tree-sitter/blob/master/.github/workflows/build.yml?rgh-link-date=2025-06-25T22%3A23%3A38Z#L194-L204)
> 
> I wonder is there something that can be done here?

I'd suggest opening an issue for this.
