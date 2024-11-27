From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Wed, 27 Nov 2024 12:05:44 +0000
Message-ID: <350069.c2503705867@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2503705867
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up getting cudaSupport enabled. Wivrn builds with it, but it never finishes building onnxruntime or opencv. Everytime I rebuild they almost finish building but then the build fails saying it was cancelled by the user. I don't know whether or not this is an issue with this package or not. I've tried to build both this PR and the current version in nixpkgs, both fail the same way
