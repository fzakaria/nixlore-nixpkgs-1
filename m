From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Removal of uneeded argument
Date: Sun, 26 May 2024 14:07:31 +0000
Message-ID: <313981.c2132236349@nixpkgs.nixlore.dev>
In-Reply-To: <313981@nixpkgs.nixlore.dev>
References: <313981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313981#issuecomment-2132236349
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still have `fetchFromGitHub`, and the others `fetch*` to remove (so 2 prs)
```
nix run nixpkgs#deadnix -- pkgs -o json | grep "Unused lambda pattern: fetch"
136
```

Deadninx reports `1577` others type of "Unused lambda pattern" which needs manual check to see what should be removed. They need sto be group int small chunks to make manageable prs
