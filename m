From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.protobuf: propagate pkgs.protobuf
Date: Fri, 18 Oct 2024 02:07:43 +0000
Message-ID: <349270.rc1805720987@nixpkgs.nixlore.dev>
In-Reply-To: <349270.rc1805499438@nixpkgs.nixlore.dev>
References: <349270@nixpkgs.nixlore.dev> <349270.rc1805499438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349270#discussion_r1805720987
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix

> RE: Splicing
> 
> Unless there's even more magic that I know not of, I think splicing doesn't work this way yet:
> 
> ![image](https://private-user-images.githubusercontent.com/9720532/377647284-a6f21b61-d994-45cf-b939-cb987754c550.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjkyMTczNjAsIm5iZiI6MTcyOTIxNzA2MCwicGF0aCI6Ii85NzIwNTMyLzM3NzY0NzI4NC1hNmYyMWI2MS1kOTk0LTQ1Y2YtYjkzOS1jYjk4Nzc1NGM1NTAucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MTAxOCUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDEwMThUMDIwNDIwWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9NTI0MDk0YjAzZjdkNjg3MjU2MDdkOTg0NGRmMzQ4MTEwNzY2YzNlOGYxNDA4YzEwOTNjYWU1Njc3NTE0NjA2NyZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.Ta3BhjYzvC71VbSQMBdonRYXTyiDcCcKtP8eZizeT2A)
> 
> But maybe that's what @Artturin's #349316 would change?

That's normal, derivations inside derivations aren't spliced
