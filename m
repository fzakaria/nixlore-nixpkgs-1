From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all-chat: init at 2.6.2
Date: Tue, 20 Feb 2024 10:12:07 +0000
Message-ID: <285719.c1953881610@nixpkgs.nixlore.dev>
In-Reply-To: <285719@nixpkgs.nixlore.dev>
References: <285719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285719#issuecomment-1953881610
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution was to do:

```
nix run --override-input nixpkgs nixpkgs/nixos-unstable --impure github:guibou/nixGL -- nix run nixpkgs#gpt4all-chat
```
