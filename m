From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer: update astindev
Date: Sat, 15 Jun 2024 08:42:16 +0000
Message-ID: <319788.c2169215031@nixpkgs.nixlore.dev>
In-Reply-To: <319788@nixpkgs.nixlore.dev>
References: <319788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319788#issuecomment-2169215031
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What commit message can I use to update only the maintainer of a package?

you would do one commit per attribute, Something like 
```
package-name: update renamed maintainer
```

btw, you have an option of just updating `githubId` and keeping `maintainers.astindev`. up to you
