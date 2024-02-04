From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripthaus: init at 0.5.1
Date: Sun, 04 Feb 2024 04:34:08 +0000
Message-ID: <286194.c1925577877@nixpkgs.nixlore.dev>
In-Reply-To: <286194@nixpkgs.nixlore.dev>
References: <286194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286194#issuecomment-1925577877
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286194` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- scripthaus

Also tested built `scripthaus` binary and it works as expected:

    [nix-shell:~/.../nixpkgs-review/pr-286194-1]$ cat commands.md
    This is the simplest ScriptHaus command.
    The markdown before the command will turn into help text.

    ```bash
    # @scripthaus command hi - a simple command that just echos "hi" to the console
    echo hi
    ```
    [nix-shell:~/.../nixpkgs-review/pr-286194-1]$ ./results/scripthaus/bin/scripthaus run commands.md::hi
    hi
