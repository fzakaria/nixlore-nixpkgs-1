From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.fstarlang.fstar-vscode-assistant: init at 0.17.1
Date: Sun, 02 Mar 2025 19:18:31 +0000
Message-ID: <385058.r2652796902@nixpkgs.nixlore.dev>
In-Reply-To: <385058@nixpkgs.nixlore.dev>
References: <385058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385058#pullrequestreview-2652796902
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I forgot to ask you to add the link to the extension in `pkgs/applications/editors/vscode/extensions/default.nix`.

Something like this: 

```nix
      fstarlang.fstar-vscode-assistant = callPackage ./fstarlang.fstar-vscode-assistant { };
```

Make sure to add it at the right place and include this change in the last commit of this PR.
