From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.9.2 -> 0.10
Date: Sun, 22 Sep 2024 13:08:15 +0000
Message-ID: <343282.c2366781166@nixpkgs.nixlore.dev>
In-Reply-To: <343282@nixpkgs.nixlore.dev>
References: <343282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343282#issuecomment-2366781166
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to apologize! It is very common here to ignore other platforms than NixOS on x86_64, you went above and above to fix it! I don't currently have mpd set up to test properly, but it builds and launches perfectly.
> 
> Result of `nixpkgs-review pr 343282` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> I am not sure if the comment
> 
> > clang16(24.11 darwin) doesn't support c++20
> 
> is accurate, as I thought the problem was that `boost` does not support c++20, and MacOS uses a newer clang? I might be wrong, though, and great job anyways!

Because std::result_of was removed in c++20 for clang.
Thank u very much. I have learned a lot.
