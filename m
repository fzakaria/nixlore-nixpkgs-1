From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sun, 26 Nov 2023 15:48:40 +0000
Message-ID: <269551.c1826818480@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1826818480
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion we need some error message that explains that the wrong linker.

I don't think we need to explain the technical reasons, but we need something better that "foo: file does not exist".

I'm fine with linking to a resource that explains the details. But this resource needs to be in place "forever".

If we decide to link somewhere, we have to commit to this and maintain the resource for a very long time.

I am clearly against advertising third party tools from the error on the terminal, though when linking to a more thorough explanation of the problem, we can mention those as ways to work around, perhaps comparing with pros and cons.
