From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Thu, 03 Oct 2024 13:17:31 +0000
Message-ID: <345758.c2391400608@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2391400608
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we just follow what the AUR [did](https://aur.archlinux.org/packages/ryujinx#comment-993043)? Any mirror pointed at the same commit hash would suffice. Then we just drop `passthru.updateScript` and the script file itself.
