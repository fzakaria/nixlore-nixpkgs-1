From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidStudioPackages.{stable, beta, canary}: update to latest releases
Date: Wed, 10 Apr 2024 09:35:07 +0000
Message-ID: <303037.c2047030941@nixpkgs.nixlore.dev>
In-Reply-To: <303037@nixpkgs.nixlore.dev>
References: <303037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303037#issuecomment-2047030941
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> emulator is indeed broken, but I think it's not tied to version of android studio but to version of SDK
> 
> maybe @msfjarvis can comment, if emulator works for you
> 

Just checked, emulator's definitely broken. I don't think this PR specifically broke it, since I also got a report yesterday from another person that it was broken for them too on nixpkgs-unstable. I think this PR can be merged and I'll look into the emulator separately.
