From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rstudio cranberry hibiscus
Date: Mon, 11 Nov 2024 08:47:38 +0000
Message-ID: <355089.c2467562392@nixpkgs.nixlore.dev>
In-Reply-To: <355089@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089#issuecomment-2467562392
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I get on non-NixOS linux:

```
the symlink /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin/diagnostics is broken, it points to /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/lib/rstudio/bin/diagnostics (which is missing)
rewriting symlink /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin/diagnostics to be relative to /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394
the symlink /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin/rstudio is broken, it points to /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/lib/rstudio/bin/rstudio (which is missing)
rewriting symlink /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin/rstudio to be relative to /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394
rewriting symlink /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin/.rpostback-wrapped to be relative to /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394
Running phase: postPatchMkspecs

[nix-shell:~/bin]$ rstudio
bash: rstudio: command not found

[nix-shell:~/bin]$ rstudio-bin
bash: rstudio-bin: command not found
```
