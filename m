From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Tue, 29 Apr 2025 15:16:36 +0000
Message-ID: <378105.c2839309520@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2839309520
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I was just thinking about that as well. It is possible (though unusual) to run some tests only on certain platforms, I'd have to check their test suite to see. Anyway, I think the most practical solution is to ignore those tests on Darwin.
> 
> Something like
> 
> ```nix
> checkFlags = [
>     # fail in Darwin sandbox
>     "--skip=cli::cli::tests::nested_network_dependency_run_test"
>   ];
> ```
> 
> (similar elements for other tests)

I am always stepping into the "unusual" cases...
Can you give me some reference or context to understand this case?

Also, building on Darwin success, and to build the package, is running the rust tests, is that correct?
