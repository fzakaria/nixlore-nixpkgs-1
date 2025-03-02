From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Sun, 02 Mar 2025 02:56:24 +0000
Message-ID: <386288.rc1976529547@nixpkgs.nixlore.dev>
In-Reply-To: <386288.rc1976527794@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.rc1976527794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r1976529547
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/07_module_request.yml b/.github/ISSUE_TEMPLATE/07_module_request.yml
> @@ -19,27 +19,10 @@ body:
>          Welcome to Nixpkgs. Please replace the **`Module Request: nixos/MODULENAME`** template above with the correct module name (As seen in the [NixOS Option Search](https://search.nixos.org/options)).
>  
>          > [!TIP]
> -        > For instance, if you were filing a request against the missing `hello` module, your title would be as follows:
> -        > `Module Request: nixos/hello`
> +        > For instance, if you were filing a request for a new `services.hello` / `programs.hello` / `hardware.hello` module, your title would be as follows:

That's what I originally had, but this seems slightly better because it describes the requester's intent of the module a bit better. On the other hand, `nixos/<modulename>` _is_ a bit shorter.

I'm aware there's a lot of different top-level modules, but one of two things is almost certainly true:

1. The requester is new to nixpkgs/nixos. This means they are likely not going to be requesting changes to modules not in the three namespaces I've put as examples.
2. The requester is not new to nixpkgs/nixos, and knows to write e.g. `nixos/boot/exampleboot`.

I don't have strong feelings for either `nixos/<modulename>` vs `nixos/<full>/<modulename>`. If you do, I'm happy to change it.
