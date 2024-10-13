From: "DocBrown101" <DocBrown101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Sun, 13 Oct 2024 16:51:12 +0000
Message-ID: <303865.c2409048136@nixpkgs.nixlore.dev>
In-Reply-To: <303865@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#issuecomment-2409048136
X-GitHub-Login: DocBrown101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the only thing missing here the formatting of the deps.nix or why does it not continue?

```
Please go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/by-name/so/sourcegit/deps.nix'
```
