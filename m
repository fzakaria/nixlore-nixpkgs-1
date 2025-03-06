From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-migrate: init at 0.1.1
Date: Thu, 06 Mar 2025 20:42:05 +0000
Message-ID: <387698.c2704895974@nixpkgs.nixlore.dev>
In-Reply-To: <387698@nixpkgs.nixlore.dev>
References: <387698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387698#issuecomment-2704895974
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review, it originally failed in building poetry, but a few minutes later it was successful (I think because of where nixpkgs:master was). The initial failed log is available in this comment's edit history.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 387698`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-migrate.dist

### Logs

- [poetryPlugins.poetry-plugin-migrate-x86_64-linux.log](https://github.com/user-attachments/files/19115176/poetryPlugins.poetry-plugin-migrate-x86_64-linux.log)
- [poetryPlugins.poetry-plugin-migrate.dist-x86_64-linux.log](https://github.com/user-attachments/files/19115177/poetryPlugins.poetry-plugin-migrate.dist-x86_64-linux.log)
