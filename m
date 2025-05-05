From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-syntax-highlighting: remove unused input
Date: Mon, 05 May 2025 14:41:22 +0000
Message-ID: <404380.r2815069254@nixpkgs.nixlore.dev>
In-Reply-To: <404380@nixpkgs.nixlore.dev>
References: <404380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404380#pullrequestreview-2815069254
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm there are no issues with:

```nix
  programs.zsh = {
    enable = true;
    syntaxHighlighting.enable = true;
  };
```

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
