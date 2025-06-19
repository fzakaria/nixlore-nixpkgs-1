From: "moinessim" <moinessim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Thu, 19 Jun 2025 14:48:44 +0000
Message-ID: <283430.c2988386683@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988386683
X-GitHub-Login: moinessim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a nuget library with a DLL, but without an executable.
It is a library to be imported, not a program to be executed.

On Thu, Jun 19, 2025, 7:53 AM Pavel Anpin ***@***.***> wrote:

> *anpin* left a comment (NixOS/nixpkgs#283430)
> <https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988012034>
>
> @Gastove <https://github.com/Gastove> please elaborate on what you are
> trying to achieve when packing a nuget without a *.DLL
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988012034>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ALJ4XTFFUTPY5V5JGUVB5L33EKXFNAVCNFSM6AAAAAB2JKVLPGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDSOBYGAYTEMBTGQ>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
