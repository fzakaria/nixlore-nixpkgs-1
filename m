From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.25.3 -> 0.25.4
Date: Wed, 25 Jun 2025 22:23:38 +0000
Message-ID: <407912.c3006411025@nixpkgs.nixlore.dev>
In-Reply-To: <407912@nixpkgs.nixlore.dev>
References: <407912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407912#issuecomment-3006411025
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can attest that webUI support indeed works on this version (it was broken on 25.05).
However, the webUI used to produce both .js and .wasm files to the lib folder. 
Something changed in the upstream such that the .js file is not included anymore. 
Looking at the upstream repository, it seems to use different build instructions: https://github.com/tree-sitter/tree-sitter/blob/master/.github/workflows/build.yml#L194-L204

I wonder is there something that can be done here?
