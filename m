From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: add section on getting your PR merged
Date: Sat, 28 Sep 2024 07:50:42 +0000
Message-ID: <345033.rc1779438618@nixpkgs.nixlore.dev>
In-Reply-To: <345033.patch.22db2dc95358@nixpkgs.nixlore.dev>
References: <345033@nixpkgs.nixlore.dev> <345033.patch.22db2dc95358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345033#discussion_r1779438618
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -651,3 +651,79 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +2. Whether the code quality of your changes is good
> +3. Whether the artefacts produced by the code are good
> +
> +If you want your PR to get merged quickly and smoothly, it is in your best interest to help convince committers in these three aspects.
> +
> +### How to help committers assess your PR
> +
> +For the committer to judge your intention, it's best to explain why you've made your change. For trivial changes like version updates, you can omit this part of course because the intention is obvious but for anything more nuanced or even major version upgrades, it helps if you explain the background behind your change a bit. E.g. if you're adding a package, explain what it is and why it should be in Nixpkgs.

This is somewhat contrary to other parts of the documentation where we suggest to include a changelog url for version upgrades. I quite like this suggestion.
