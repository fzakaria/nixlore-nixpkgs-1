From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: fetchAttrs: ${name}-deps.tar.gz is platform-dependent
Date: Sat, 25 May 2024 11:57:23 +0000
Message-ID: <289016.c2131229865@nixpkgs.nixlore.dev>
In-Reply-To: <289016@nixpkgs.nixlore.dev>
References: <289016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289016#issuecomment-2131229865
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think with bzlmod we can integrate bazel packages into nixpkgs in a way that is closer to other package managers. I'm not sure how long it will take for large projects like tensorflow to adopt it: https://github.com/tensorflow/tensorflow/issues/62598.
