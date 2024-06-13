From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-awatcher: init at 0.2.7
Date: Thu, 13 Jun 2024 10:37:51 +0000
Message-ID: <315864.c2165274370@nixpkgs.nixlore.dev>
In-Reply-To: <315864@nixpkgs.nixlore.dev>
References: <315864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315864#issuecomment-2165274370
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to merge the other PR, but it seems stale and was several versions behind. It also include the `Cargo.lock`, by the opposite to here.

1. Thanks for callout, I did destroy the commit that I had changed to use the latest version and didn't notice it, it should be the latest version now.
2. You pull the Cargo.lock at build time, I pre-pulled it, both might exist and I am using what I saw in the rust's nixos documentation, what is the issue?
