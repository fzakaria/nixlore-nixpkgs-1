From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 18:08:50 +0000
Message-ID: <310655.rc1597685480@nixpkgs.nixlore.dev>
In-Reply-To: <310655.rc1597680884@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.rc1597680884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597685480
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, starlette-wtf
> +, beancount-parser
> +, beancount-black
> +, beanhub-import
> +, beanhub-forms
> +, poetry-core
> +, httpx
> +, pytestCheckHook

@ambroisie hey, thanks! sorry I am pretty new to contributing to nixpkgs. I usually run

```
nix fmt .
```

for my own nix projects. I just tried to run it but it says

```
error: flake 'git+file:///home/fangpen/workspace/playground/nixpkgs' does not provide attribute 'formatter.x86_64-linux'
```

ideally I think there should be a tool for this. but if not it's okay, thanks for calling it out anyway 🙇‍♀️
