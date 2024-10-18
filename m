From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Fri, 18 Oct 2024 07:01:45 +0000
Message-ID: <349469.c2421593072@nixpkgs.nixlore.dev>
In-Reply-To: <349469@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#issuecomment-2421593072
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for webkit mac os version specific archives provided in playwright https://github.com/microsoft/playwright/blob/29c84a33c386e10dd294a5bcf9f24b9988d1777c/packages/playwright-core/src/server/registry/index.ts#L212-L221
>  update script uses nix store prefetch-file that produce different hash than fetchzip with stripRoot = false
> 

@phaer @teto do you have any ideas how to solve the problems?
