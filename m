From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --sudo --ask-sudo-password fails with sudo-rs
Date: Mon, 06 Jan 2025 17:03:45 +0000
Message-ID: <371156.c2573530008@nixpkgs.nixlore.dev>
In-Reply-To: <371156@nixpkgs.nixlore.dev>
References: <371156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371156#issuecomment-2573530008
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@squell, by the way:

```
       -p prompt, --prompt=prompt
               Use a custom password prompt with optional escape
               sequences.  The following percent (‘%’) escape sequences
               are supported by the sudoers policy:
```

It is very clear in the documentation that `--prompt` is about the password prompt, not other prompts. So the case for `pam_pkcs11` is a non-issue.
