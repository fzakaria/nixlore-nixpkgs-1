From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: fix `nix flake check --all-systems --no-build` again
Date: Wed, 02 Apr 2025 19:02:06 +0000
Message-ID: <395520.c2773449414@nixpkgs.nixlore.dev>
In-Reply-To: <395520@nixpkgs.nixlore.dev>
References: <395520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395520#issuecomment-2773449414
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can, but first we should probably figure out why it's not working on `master`....

https://github.com/NixOS/nixpkgs/actions/runs/14227250942/job/39869618488

```
path '/home/runner/work/nixpkgs/nixpkgs' does not contain a 'flake.nix', searching up
```

The flake.nix file is right there... https://github.com/NixOS/nixpkgs/blob/31da4b2ce2f1f38cb38fce439616ba97a9d10637/flake.nix
