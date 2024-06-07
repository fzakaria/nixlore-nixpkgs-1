From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Fri, 07 Jun 2024 19:49:47 +0000
Message-ID: <291040.c2155456942@nixpkgs.nixlore.dev>
In-Reply-To: <291040@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#issuecomment-2155456942
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been using this locally and worked around this by just disabling tests for these.
> ```diff
> +  disabledTestPaths = [
> +    "tests/generated/test_expression_parsing.py"
> +    "tests/gdradon/test_executable.py"
> +  ];
> ```

It seems to be working for me, but the inconsistency makes it difficult to tell. Hopefully everything is good now, but if anyone still has issues, let me know!
