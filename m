From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Thu, 19 Dec 2024 21:17:29 +0000
Message-ID: <305015.c2555790325@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2555790325
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it taking ~43G at the moment of when building 7.0.16:

```
Filesystem                   Size  Used Avail Use% Mounted on
tmpfs                        277G   43G  237G  15% /nix/tmp
```
