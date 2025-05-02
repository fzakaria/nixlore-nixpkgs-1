From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.3.1 -> 2025.1
Date: Fri, 02 May 2025 09:41:24 +0000
Message-ID: <399364.c2846807024@nixpkgs.nixlore.dev>
In-Reply-To: <399364@nixpkgs.nixlore.dev>
References: <399364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399364#issuecomment-2846807024
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2025.01 (CLion and RustRover), every time I open the IDE terminal, I get this:

```
tr: command not found
perl: command not found
tr: command not found
perl: command not found
... (indefinitely)
```

Any one else experiencing this? What's the right way to fix this? This happens with the classic and the new terminal engine.

I can workaround it by pressing CTRL+C and entering zsh afterwards.
