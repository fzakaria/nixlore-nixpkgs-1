From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm does not enable `LLVM_ENABLE_ZSTD` for handling zstd compressed debug sections
Date: Mon, 13 Jul 2026 01:48:43 +0000
Message-ID: <347795.c4953720619@nixpkgs.nixlore.dev>
In-Reply-To: <347795@nixpkgs.nixlore.dev>
References: <347795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347795#issuecomment-4953720619
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The above PR was closed, so this unfortunately remains an issue.
> 
> I'm not sure how easy it would be to implement it (again) for the current llvm package sets. Maybe someone with more nixpkgs LLVM knowledge could chime in?

is this still really needed?

I closed this because I was quite busy and tired of no one merging this, later got a llvm update and I have to do all the things again. And I thought it was because few users really need this.

IIRC this is a simple change and now with the help of llm, anyone interested can do this IMO.

(with help of llm, not llm do everything)
