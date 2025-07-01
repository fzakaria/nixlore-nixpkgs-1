From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 20:53:12 +0000
Message-ID: <388463.c3025475639@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3025475639
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with `bin_path = "/tmp/dovecot-%{user|username|lower}";`:

```
Error: sieve: binary /tmp/dovecot-jasper/84lkfddk8d88ib7zh3zh6hmy5lrvn54x-after.svbin: save: failed to create temporary file: open(/tmp/dovecot-jasper/84lkfddk8d88ib7zh3zh6hmy5lrvn54x-after.svbin.) failed: Permission denied (euid=986(dovemail) egid=985(dovemail) missing +w perm: /tmp/dovecot-jasper, dir owner missing perms)
```
