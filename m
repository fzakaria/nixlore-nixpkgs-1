From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.14.0-1.25074.7 -> 4.14.0-2.25120.5
Date: Thu, 13 Mar 2025 08:57:40 +0000
Message-ID: <388037.c2720479907@nixpkgs.nixlore.dev>
In-Reply-To: <388037@nixpkgs.nixlore.dev>
References: <388037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388037#issuecomment-2720479907
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> Then it exists with non-zero exit code without any error.
> 
> Do you know if it's some kind of known issue?

interesting, I see the same behaviour if I run the update script.
`fetch-deps` doesn't actually update the deps.

I suspect this might be another packing issue with `dotnet-tools`? @corngood might have some input
