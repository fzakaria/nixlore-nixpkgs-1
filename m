From: "BhasherBEL" <BhasherBEL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-awatcher: init at 0.2.7
Date: Thu, 13 Jun 2024 18:32:15 +0000
Message-ID: <315864.c2166518953@nixpkgs.nixlore.dev>
In-Reply-To: <315864@nixpkgs.nixlore.dev>
References: <315864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315864#issuecomment-2166518953
X-GitHub-Login: BhasherBEL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. Thanks for callout, I did destroy the commit that I had changed to use the latest version and didn't notice it, it should be the latest version now.

Yup, it's perfect now, my comment was anterior to that change.

>     2. You pull the Cargo.lock at build time, I pre-pulled it, both might exist and I am using what I saw in the rust's nixos documentation, what is the issue?

I can agree with you and did that at first, but I changed due to a [comment](https://github.com/NixOS/nixpkgs/pull/315864#discussion_r1633257386). 

To be honest I don't really care which PR is merged, but I would love to see this package in `nixpkgs`, so if it's faster with your PR, I'm in.
