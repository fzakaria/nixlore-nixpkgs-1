From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Wed, 17 Jan 2024 11:55:27 +0000
Message-ID: <280826.c1895657160@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1895657160
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue when I couldn't access my yubikey anymore via pcsc for commits.

The above solution worked for me.

---

I'm going to add some comments for SEO so this is easier to find

```
gpg: selecting card failed: Service is not running
gpg: OpenPGP card not available: Service is not running


scdaemon[4644]: pcsc_establish_context failed: inserted card
```
