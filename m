From: "petrkozorezov" <petrkozorezov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchbase-shell: init at 1.0.0
Date: Mon, 14 Oct 2024 10:39:32 +0000
Message-ID: <347727.rc1799222825@nixpkgs.nixlore.dev>
In-Reply-To: <347727.rc1798259962@nixpkgs.nixlore.dev>
References: <347727@nixpkgs.nixlore.dev> <347727.rc1798259962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347727#discussion_r1799222825
X-GitHub-Login: petrkozorezov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16487,6 +16487,13 @@
> [...]
>      name = "Peter Simons";
>    };
> +  petrkozorezov = {
> +    email = "petr.kozorezov@gmail.com";
> +    github = "petrkozorezov";
> +    githubId = 645017;
> +    name = "Petr Kozorezov";
> +    keys = [ { fingerprint = "7F1A 353D 3D6D 9CEF 63A9  B5C6 699F 32D5 9999 7C90"; } ];

It was an issue with key email verification.
Should work now.
