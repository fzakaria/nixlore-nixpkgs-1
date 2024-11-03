From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplumber: init at 0.39.2
Date: Sun, 03 Nov 2024 19:02:13 +0000
Message-ID: <344346.rc1827045749@nixpkgs.nixlore.dev>
In-Reply-To: <344346.patch.08c85965551e@nixpkgs.nixlore.dev>
References: <344346@nixpkgs.nixlore.dev> <344346.patch.08c85965551e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344346#discussion_r1827045749
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19159,6 +19159,12 @@
>      githubId = 18403034;
>      name = "Shaddy";
>    };
> +  shadowapex = {

Should ideally be in an isolated commit.
