From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.5.57 -> 1.6.30
Date: Sat, 02 Nov 2024 20:40:12 +0000
Message-ID: <349683.r2411716679@nixpkgs.nixlore.dev>
In-Reply-To: <349683@nixpkgs.nixlore.dev>
References: <349683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349683#pullrequestreview-2411716679
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 349683` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

---

1.6.30 is still a pre-release, but I think it's acceptable since the package is currently broken, due to the Deno 2 issue.

From the release schedule point of view, I think the Quarto breaking change is also fine, for the same reason.

Sorry if I have been slow to respond. I don't have many occasions to use Quarto anymore, so if someone wants to replace me as maintainer, feel free to step up!

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
