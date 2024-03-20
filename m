From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envsubst segfaults on startup
Date: Wed, 20 Mar 2024 07:13:48 +0000
Message-ID: <297339.c2008927164@nixpkgs.nixlore.dev>
In-Reply-To: <297339@nixpkgs.nixlore.dev>
References: <297339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297339#issuecomment-2008927164
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Linux.

Same path - /nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2
Though this was built locally and not substituted.

```
sha256sum /nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2/bin/envsubst 
08f45aa45383ed3cee33352c3d720cdc016044d273108406e0505ee5ee0bae34  /nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2/bin/envsubst
```
