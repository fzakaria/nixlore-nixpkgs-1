From: "hennk" <hennk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetryPlugins.poeblix: renamed from poetryPlugins.poetry-plugin-poeblix
Date: Sun, 31 Mar 2024 14:29:54 +0000
Message-ID: <300432.c2028773159@nixpkgs.nixlore.dev>
In-Reply-To: <300432@nixpkgs.nixlore.dev>
References: <300432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300432#issuecomment-2028773159
X-GitHub-Login: hennk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, will do, thank you

On Sun, Mar 31, 2024, 15:48 Robert Schütz ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/tools/package-management/poetry/plugins/poeblix.nix
> <https://github.com/NixOS/nixpkgs/pull/300432#discussion_r1545676214>:
>
> >    pythonImportsCheck = ["poeblix"];
>
> +  # Needs a working poetry with this plugin already installed
>
> they depend on having installed the plugin in poetry beforehand
>
> There is no difference between that and having both poetry and poeblix in
> $PYTHONPATH.
>
> Apart from that, currently one of the tests,
> https://github.com/spoorn/poeblix/blob/main/test/test_walkthrough.py#L10
> , fails with python 3.11 (in upstream, not related to nixpkgs).
>
> Please open an upstream issue about that and quote it as the reason for
> disabling tests instead.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/300432#discussion_r1545676214>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACQEQZEEDFYCM4E6J3DW6TY3AH2FAVCNFSM6AAAAABFQGKJNGVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTSNZQGI2TSOBVGQ>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
