From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 17:55:06 +0000
Message-ID: <281331.rc1710015529@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1709577888@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1709577888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1710015529
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -24,6 +24,23 @@ back into the test driver command line upon its completion. This allows
>  you to inspect the state of the VMs after the test (e.g. to debug the
>  test script).
>  
> +## Separating outputs {#sec-nixos-test-separating-outputs}
> +
> +Logs from the running virtual machines get output in-line and can be disruptive
> +while using the python REPL. You can separate these streams by redirecting
> +stderr:

Yeah, I guess I was trying to match the style of the document. Should I reformat the page since I'm editing it anyways, or should that be its own PR?
