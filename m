From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sun, 23 Feb 2025 20:10:03 +0000
Message-ID: <384329.rc1966873348@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1966865620@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1966865620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966873348
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  setuptools,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "inflate64";
> +  version = "1.0.1";
> +

I agree this is neater, but I'm not convinced such minor stylistic preferences are worth the friction of requesting changes.

Seems to go against the principles laid out in [How to review pull requests](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-review-pull-requests) and [A reviewer requested a bunch of insubstantial changes on my PR](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes-on-my-pr), though maybe my interpretation is off.

Maybe consider marking such minor feedback as a nitpick, or explain why you think it is important? :slightly_smiling_face:
