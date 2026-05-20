From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 20 May 2026 12:27:40 +0000
Message-ID: <424464.c4498377810@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4498377810
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really cool addition. The only thing that might confuse users, is that plugins are enabled by default according to [official Navidrome documentation](https://www.navidrome.org/docs/usage/features/plugins/#server-configuration), but NixOS service now requires either enabling it manually, or using `services.navidrome.plugins`.

https://github.com/user-attachments/assets/b676bd4b-ee15-4f7c-bca0-ae0279ad9854

So technically speaking it is a breaking change. Users, that previously installed their plugins imperatively will now have to either migrate to declarative approach, or enable plugins manually.

Anyway, great work!
