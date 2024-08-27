From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-timelogs: init at 0.3.0
Date: Tue, 27 Aug 2024 13:34:47 +0000
Message-ID: <337461.c2312582819@nixpkgs.nixlore.dev>
In-Reply-To: <337461@nixpkgs.nixlore.dev>
References: <337461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337461#issuecomment-2312582819
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phip1611 You need to still defeat the CI:

```
pkgs/by-name/gi/gitlab-timelogs/package.nix: not formatted
Some new/changed Nix files are not properly formatted
Please go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/by-name/gi/gitlab-timelogs/package.nix'
If you're having trouble, please ping @NixOS/nix-formatting
```
