From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pahole: 1.26 -> 1.27
Date: Thu, 01 Aug 2024 14:10:48 +0000
Message-ID: <319160.c2263183082@nixpkgs.nixlore.dev>
In-Reply-To: <319160@nixpkgs.nixlore.dev>
References: <319160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319160#issuecomment-2263183082
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we actively do that, but on the other hand there's no strict hurry to merge this either, so let's put this on hold until that is fixed

Maybe I should upstream a kernel built with Clang and LTO (would help to assert our kernel modules build against this scenario), [mine](https://www.nyx.chaotic.cx/#t-t1-packages) broke after this bump :cry: 

**EDIT**: Solution is a second patch by Arnaldo: https://lore.kernel.org/all/ZnGZ71a4E29kPrvS@x1/
