From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: 0.1.3 -> 0.2.0
Date: Sun, 26 May 2024 07:18:14 +0000
Message-ID: <314593.r2079466083@nixpkgs.nixlore.dev>
In-Reply-To: <314593@nixpkgs.nixlore.dev>
References: <314593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314593#pullrequestreview-2079466083
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have checked the behavior on `x86_64-linux`, the new feature `--verify` looks worked!

```console
nix build github:r-ryantm/nixpkgs/dbad3655f3f7778aa3d176ff4904d21351ac2075#pinact
cd my_github_project
GITHUB_TOKEN="$(gh auth token)" /nix/store/lc3k3yq1fgcs6yhfz8m2z43kxgzi89xl-pinact-0.2.0/bin/pinact run --verify
```

🎉

Reviewed-by: kachick <kachick@users.noreply.github.com>
