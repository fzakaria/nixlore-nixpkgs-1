From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 13:25:39 +0000
Message-ID: <368656.rc1898906877@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524714062@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524714062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898906877
X-GitHub-Login: donovanglover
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

Using both `placeholder`s and `value`s makes it harder to tell which fields are filled out and which aren't, which can result in incomplete issues.

For simplicity, never assuming the `value` a user wants seems ideal.
