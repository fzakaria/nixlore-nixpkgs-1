From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Tue, 05 Dec 2023 15:27:08 +0000
Message-ID: <272083.rc1415809673@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1415809673
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,64 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +Follow these guidelines for proposing a change to the interface of `lib`.
> +
> +- **Provide a Motivation**
> +
> +  Clearly describe why the change is necessary and its use cases.
> +
> +  Make sure that the change benefits the user more than the added mental effort of looking it up and keeping track of its definition.
> +  If the same can be done with the existing interface,

```suggestion
  If the same can reasonably be done with the existing interface,
```
