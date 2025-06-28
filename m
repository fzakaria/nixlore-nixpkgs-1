From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Sat, 28 Jun 2025 18:31:20 +0000
Message-ID: <384582.c3015974363@nixpkgs.nixlore.dev>
In-Reply-To: <384582@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#issuecomment-3015974363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If something is for someone not working, please post your setup and try to figure out why sendmail fails with strace and grepping for something like sendmail.

I tested this usually like:

```
strace -p $PID_OF_GITEA | rg sendmail -C 50
```
