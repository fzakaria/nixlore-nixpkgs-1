From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Wed, 02 Oct 2024 22:27:25 +0000
Message-ID: <346018.c2389794513@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2389794513
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in agreement for removal. Kernel flavours should really only be provided for the latest and/or lts branches. Anything beyond that just doesnt seem practical to support.

Perhaps we could offer better documented tooling that provides users with the ability to bring forth a custom kernel variant fairly easily. I don't really think this is an extremely popular option though, given like you said, nobody noticed a derivation that was broken for months.
