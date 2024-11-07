From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.19.0 -> 1.21.0
Date: Thu, 07 Nov 2024 22:54:46 +0000
Message-ID: <354204.c2463386078@nixpkgs.nixlore.dev>
In-Reply-To: <354204@nixpkgs.nixlore.dev>
References: <354204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354204#issuecomment-2463386078
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think they still need to be there, yes. `docstubs` needs to be in the `let [...] in` block, and that needs access to `src`, which needs access to `version`.

Ins't this achievable with `finalAttrs` or `rec` ? (I could be wrong).
