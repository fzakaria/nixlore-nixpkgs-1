From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Tue, 01 Jul 2025 18:30:20 +0000
Message-ID: <386392.c3025111291@nixpkgs.nixlore.dev>
In-Reply-To: <386392@nixpkgs.nixlore.dev>
References: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392#issuecomment-3025111291
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue after upgrading my server form 24.11 to 25.05:
```
$ journalctl -g pam
juil. 01 18:22:47 nixpi sudo[1335]: PAM unable to dlopen(/nix/store/f67sp5s8j4gw6v6b3z7r1amqq68z86v2-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so): /nix/store/f67sp5s8j4gw6v6b3z7r1amqq68z86v2-pam_ssh_>
juil. 01 18:22:47 nixpi sudo[1335]: PAM adding faulty module: /nix/store/f67sp5s8j4gw6v6b3z7r1amqq68z86v2-pam_ssh_agent_auth-0.10.4/libexec/pam_ssh_agent_auth.so
```
