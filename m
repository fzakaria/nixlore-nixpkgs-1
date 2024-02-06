From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: implement a way to override a property based on its previous value
Date: Tue, 06 Feb 2024 07:42:05 +0000
Message-ID: <286578.c1928943043@nixpkgs.nixlore.dev>
In-Reply-To: <286578@nixpkgs.nixlore.dev>
References: <286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286578#issuecomment-1928943043
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, neither contains real-world usecases except for removing a value from a list, which could easily be solved with other solutions, while the ones I showed I can't really see how else one could solve. And while `mkPostMerge` could be used to solve that, as I already mentioned, I think utilizing priorities here would simplify the implementation and make things clearer
