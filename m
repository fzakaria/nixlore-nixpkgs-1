From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 02:31:35 +0000
Message-ID: <309100.c2099620455@nixpkgs.nixlore.dev>
In-Reply-To: <309100@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#issuecomment-2099620455
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also version 2.9.0 is out, consider bumping.

Updated, but now I'm getting `ERR_PNPM_NO_OFFLINE_META` errors when trying to build the package(speciflcally, it happens in `installPhase`), and I'm unable to figure out how to solve it. Build log is [here](https://gist.github.com/pyrox0/ccff2fc03c7821427cc48b82ffd90df9)
