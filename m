From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: switch elfutils in for abandoned libelf
Date: Fri, 08 Mar 2024 10:29:27 +0000
Message-ID: <290034.c1985442391@nixpkgs.nixlore.dev>
In-Reply-To: <290034@nixpkgs.nixlore.dev>
References: <290034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290034#issuecomment-1985442391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does ofBorg not rebase before testing? 😮‍💨

It should but maybe the build was done before the linked PR got merged? Or staging-next wasn't merged in staging, yet?

Anyway, if that was fixed, I think we can merge this. I just really wanted to avoid putting more burden on the staging-next people by breaking such a core package. 😅
