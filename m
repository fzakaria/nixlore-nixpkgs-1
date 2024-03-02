From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Sat, 02 Mar 2024 14:40:48 +0000
Message-ID: <289587.c1974818504@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#issuecomment-1974818504
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the commit message should be titled "llvmPackages.bolt: init at 17.0.6", since there's no "llvm-bolt" attribute at the top level.  In the commit message body you could explain that there needs to be an llvmPackages_16.bolt attribute, even if it doesn't work, referencing the commit I referred to before.

BTW: what about the upstream PR @Ericson2314 suggested?
