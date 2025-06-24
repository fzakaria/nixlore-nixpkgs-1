From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 24 Jun 2025 12:49:50 +0000
Message-ID: <417630.rc2163915049@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2163841959@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2163841959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2163915049
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -9,6 +9,7 @@
>    jre,
>    gradle,
>    makeBinaryWrapper,
> +  git,

I'm guessing it didn't work because of gradle using `git` to get a version number: https://github.com/structurizr/cli/pull/175/files#diff-49a96e7eea8a94af862798a45174e6ac43eb4f8b4bd40759b5da63ba31ec3ef7R63

Still, I'm not entirely sure how to read the builds.

I did try it with
```
nix run nixpkgs#nixpkgs-review -- pr 417630
```
and it did seem like the build was successful, despite there still seeming some to be some error traces?
