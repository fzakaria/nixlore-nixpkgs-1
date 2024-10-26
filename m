From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: init at 1.0.18
Date: Sat, 26 Oct 2024 18:10:43 +0000
Message-ID: <351459.c2439679908@nixpkgs.nixlore.dev>
In-Reply-To: <351459@nixpkgs.nixlore.dev>
References: <351459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351459#issuecomment-2439679908
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s surprising to see an issue with a missing `Cargo.lock` file, as there is one located in `src-tauri/`. Additionally, I ran `nixpkgs-review` on this pull request, and it completed successfully without any errors.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351459`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wealthfolio
