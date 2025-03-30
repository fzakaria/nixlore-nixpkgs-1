From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Sun, 30 Mar 2025 17:24:53 +0000
Message-ID: <394651.rc2020205629@nixpkgs.nixlore.dev>
In-Reply-To: <394651.patch.4e8e483a4fc3@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.patch.4e8e483a4fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020205629
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "0.23.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tree-sitter";
> +    repo = "tree-sitter-c-sharp";
> +    rev = "v${version}";
> +    hash = "sha256-weH0nyLpvVK/OpgvOjTuJdH2Hm4a1wVshHmhUdFq3XA=";
> +  };

In your new files you pull version and src into the let blocks, in the above you pulled the version into a new let block but left src in. I'm trying to figure out the rhythm you're following with these.
