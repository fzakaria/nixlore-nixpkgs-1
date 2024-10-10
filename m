From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Thu, 10 Oct 2024 12:33:41 +0000
Message-ID: <347610.rc1795337201@nixpkgs.nixlore.dev>
In-Reply-To: <347610.patch.b01ca00aed65@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev> <347610.patch.b01ca00aed65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610#discussion_r1795337201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -1,391 +1,4 @@
> [...]
> -
> -# CI
> -/.github/workflows @NixOS/Security @Mic92 @zowoq
> -/.github/workflows/check-nix-format.yml @infinisil
> -/.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
> -/.github/workflows/codeowners.yml @infinisil
> -/.github/OWNERS @infinisil
> -/ci @infinisil @philiptaron @NixOS/Security

We should probably keep those as a rock solid fallback to prevent accidental changes to those things in case of any issues.
