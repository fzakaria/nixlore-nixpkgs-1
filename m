From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.0 -> 1.1.1
Date: Thu, 07 Mar 2024 04:22:10 +0000
Message-ID: <293731.c1982321889@nixpkgs.nixlore.dev>
In-Reply-To: <293731@nixpkgs.nixlore.dev>
References: <293731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293731#issuecomment-1982321889
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aloxaf/fzf-tab#421 builds on Darwin — you may use this, until the bug is fixed.

```nix
src = fetchFromGitHub {
  owner = "dbaynard";
  repo = "fzf-tab";
  rev = "f53850a5088f65c9492600b4485fe5f463e90f59";
  hash = "sha256-AWoP/ZaaZd9OsYWZqr7gFnzBfv4Bz2xguP3RJ9hE83s=";
};
```

However I would like to delete my fork when the PR is closed/merged, so perhaps best to wait?
