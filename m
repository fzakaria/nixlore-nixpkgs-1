From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Mon, 18 Dec 2023 18:49:12 +0000
Message-ID: <275224.r1787515859@nixpkgs.nixlore.dev>
In-Reply-To: <275224@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#pullrequestreview-1787515859
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi !

Thanks for your first contribution!

Things left to do:

1. Move your file in `pkgs/by-name/...` and remove the entry from `all-packages.nix`
2. The PR title should be: `<name>: init at <version>`
3. The commit message should be identical to the PR title
4. It would be nice to have you as maintainer, therefore a commit to add yourself in the maintainers file (`maintainers: add br337`) needs to be made before the current commit.
5. The `pname` looks wonky, why is it containing the name of one of its dependency ?

Let me know if you need some help!
