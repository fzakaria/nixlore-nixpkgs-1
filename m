From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 16:05:55 +0000
Message-ID: <368656.rc1898946759@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898906877@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898906877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898946759
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/01 bug_report.yml b/.github/ISSUE_TEMPLATE/01 bug_report.yml
> @@ -0,0 +1,159 @@
> [...]
> +      description: "Please include a step-by-step guide for reproducing this issue."
> +      placeholder: |
> +        1. Ensure you are running Nix on Linux in an ARM machine.
> +        2. Launch `hello` using the terminal with `nix run nixpkgs#hello`.
> +      value: |
> +        1. ...
> +        2. ...
> +        3. ...

My main concern is if the user fills in something *we* don't want. Bullet points in the "Steps to Reproduce" section is a very easy to understand pattern for the maintainer who will be fixing the issue. If we don't guide users in that direction, we might end up with prose that includes every single unimportant detail about the user's setup, which is probably unrelated to the issue.
