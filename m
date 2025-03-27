From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 15:24:39 +0000
Message-ID: <393448.rc2016934009@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2016934009
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule {
> +  pname = "opkssh";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;

Look, I feel this thread is starting to grow disproportionately and taking up more time than it should. I completely understand that we all have our own preferences and opinions on how things should be done in a project, that's kinda _natural_ in open source.

That said, if you'd like to contribute, it's important to **follow the conventions currently in place**. If you disagree with them, there are two constructive options: either you choose not to contribute, or you try to improve the situation through the usual processes... for example, by opening an RFC.

To be clear: I absolutely *don't* want you to stop contributing. Contributions are always welcome and valued. But please try to understand that we can't reopen every decision (_right or wrong_) every time it's encountered in a PR. If we’re using `tag`, it’s because valid reasons led to that choice. If you disagree with it, this PR is not the right place to challenge that — it should be raised through the proper channels.

Thanks for your understanding.
