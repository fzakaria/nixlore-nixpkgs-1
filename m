From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nocodb: init
Date: Fri, 07 Feb 2025 01:11:37 +0000
Message-ID: <378544.r2600527017@nixpkgs.nixlore.dev>
In-Reply-To: <378544@nixpkgs.nixlore.dev>
References: <378544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378544#pullrequestreview-2600527017
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it by just running the binary, it created a noco.db file and worked right out of the box.

I can't say for sure about if the module works because I didn't test but diff looks good to me.

This thing is :fire:. Only lacks vector database fields for embeddings IMO.
