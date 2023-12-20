From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Wed, 20 Dec 2023 09:22:55 +0000
Message-ID: <275597.c1864129032@nixpkgs.nixlore.dev>
In-Reply-To: <275597@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#issuecomment-1864129032
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails because it now requires dotnet 8 (see https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/configure-language-version - C# 12 is supported only in dotnet 8).

I believe just updating the SDK version should work
