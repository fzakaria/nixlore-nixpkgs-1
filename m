From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recaf: init at 4.0-unstable-2024-12-11
Date: Sun, 10 Nov 2024 11:35:01 +0000
Message-ID: <350589.c2466698574@nixpkgs.nixlore.dev>
In-Reply-To: <350589@nixpkgs.nixlore.dev>
References: <350589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350589#issuecomment-2466698574
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tested it on aarch64 (both darwin & linux), and according to the logs from Ofborg, everything is fine on x86_64 as well.
>
> Try rebasing as you're about 10k commits behind master :p

You're right. Rebased and applied your `java-23-instead-of-22.patch`. Works fine now

https://github.com/user-attachments/assets/1facd22a-11e9-4875-979c-5d34daf2a615
