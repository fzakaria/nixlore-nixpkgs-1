From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Wed, 03 Jun 2026 00:27:45 +0000
Message-ID: <398998.c4608063147@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-4608063147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There shouldn't be any need to rebase as https://github.com/NixOS/nixpkgs/commit/1c4d9720dab7b8a393f2e33de4297a0e59b16707 is based on a very recent commit from master.
You should be able to do
```bash
nix run "github:NixOS/nixpkgs?ref=pull/398998/head#deltachat-tauri"
```
and if you want the absolute latest master use
```bash
nix run "github:NixOS/nixpkgs?ref=pull/398998/merge#deltachat-tauri"
```

> the menu issue is fixed

What issue were you experiencing before?
