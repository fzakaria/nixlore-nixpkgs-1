From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: add feature bands
Date: Sat, 30 Mar 2024 20:02:31 +0000
Message-ID: <299822.c2028456408@nixpkgs.nixlore.dev>
In-Reply-To: <299822@nixpkgs.nixlore.dev>
References: <299822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299822#issuecomment-2028456408
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilioziniades could you take a look at the `dotnet-outdated` change (6830aac1a9430e903c102d8c546b84a11ac49b21).  I switched it to use a composite of the 6/7/8 binary SDKs, which removes all the sdk/runtime dependent stuff from deps.nix.

Using the source-built sdk causes fetch-deps to add some dependencies, which I'll need to investigate.
