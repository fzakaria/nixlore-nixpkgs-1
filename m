From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: change bantime default to not be config breaking
Date: Sun, 22 Oct 2023 07:11:04 +0000
Message-ID: <262423.c1774016069@nixpkgs.nixlore.dev>
In-Reply-To: <262423@nixpkgs.nixlore.dev>
References: <262423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262423#issuecomment-1774016069
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now my config fails with
```
error: The option `services.fail2ban.jails.DEFAULT.settings.bantime` is defined both null and not null, in `/nix/store/4jfc6vrkmq7z5pb651jh5b4kra5f1kwp-source/nixos/modules/services/security/fail2ban.nix' and `/nix/store/pxvzhg07wja4iwhmxjmqk8dva4k6dd8a-source/hosts/server/server.nix'.
```
I really don't know how to resolve this properly
