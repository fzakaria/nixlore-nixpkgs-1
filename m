From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 06:38:50 +0000
Message-ID: <308152.rc1585940158@nixpkgs.nixlore.dev>
In-Reply-To: <308152.rc1585922531@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.rc1585922531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585940158
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "General purpose text processing utility based on the concept of pattern matching.";
> +    homepage = "https://gema.sourceforge.net/";
> +    license = lib.licenses.mit;
> +    longDescription = "Reads an input file and copies it to an output file transforming the data as specified by the patterns defined by the user.";

That's great to hear, @quag 😃

An excellent start is [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). The nixpkgs repo also provides many README.md files, the ones I found interesting and insightful are [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) and [`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md). These READMEs contain links to other READMEs, so I think this should be plenty to dig into for a start. Feel to share interesting tidbits with me that you find, I'm always curious to hear what others come across.

I've made it an occasional habit to [look for new package pull requests](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+is%3Apr+-is%3Adraft+is%3Aopen+-author%3Ar-ryantm+-label%3A%226.topic%3A+python%22+init) that seem a good fit for me to review—this is how I came across this PR 🙂 

Is this helpful for you and answers your question, @quag?
