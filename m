From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Fri, 01 Nov 2024 15:13:26 +0000
Message-ID: <303209.rc1825938897@nixpkgs.nixlore.dev>
In-Reply-To: <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r1825938897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    TerminusDB is designed to be like git, but for data. The building blocks of the model are:
> +
> +    - Revision Control: commits for every update
> +    - Diff: differences between commits can be interpreted as patches between states
> +    - Push/Pull/Clone: communicate diffs between nodes using push / pull / clone
> +    - Query: You can query any state of the database at any commit.
> +
> +    TerminusDB allows you to link JSON documents in a knowledge graph through a [document API](https://terminusdb.com/docs/document-insertion).

```suggestion
      TerminusDB is designed to be like git, but for data. The building blocks of the model are:

      - Revision Control: commits for every update
      - Diff: differences between commits can be interpreted as patches between states
      - Push/Pull/Clone: communicate diffs between nodes using push / pull / clone
      - Query: You can query any state of the database at any commit.

      TerminusDB allows you to link JSON documents in a knowledge graph through a [document API](https://terminusdb.com/docs/document-insertion).
```
