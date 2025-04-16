From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: remove unused libsoup_2_4 dependency
Date: Wed, 16 Apr 2025 14:52:11 +0000
Message-ID: <399086.c2809844194@nixpkgs.nixlore.dev>
In-Reply-To: <399086@nixpkgs.nixlore.dev>
References: <399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399086#issuecomment-2809844194
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you look through the cmake output? I dug thru cmake and satisfied pretty much all of the dependencies it asked for a few years ago. I'd like to make sure cmake doesn't want libsoup before removing it.

On April 16, 2025 12:10:24 AM PDT, "nix-owners[bot]" ***@***.***> wrote:
>@nix-owners[bot] requested your review on: NixOS/nixpkgs#399086 darktable: remove unused libsoup_2_4 dependency.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/399086#event-17283247427
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
