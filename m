From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 28 Mar 2025 17:14:15 +0000
Message-ID: <389585.c2761962112@nixpkgs.nixlore.dev>
In-Reply-To: <389585@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#issuecomment-2761962112
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to update the vscode extension, I added `meta.platforms set to:

```
platforms = [
  "x86_64-linux"
  "x86_64-darwin"
  "aarch64-linux"
  "aarch64-darwin"
];
```

The command I run is: `vscode-extensions-update --platforms vscode-extensions.visualjj.visualjj`

But it only update the `x86_64-linux` (my own local platform). Is there a way to update all the platforms available?
