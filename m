From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: support cross compilation
Date: Fri, 08 Dec 2023 06:06:36 +0000
Message-ID: <269169.c1846595777@nixpkgs.nixlore.dev>
In-Reply-To: <269169@nixpkgs.nixlore.dev>
References: <269169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269169#issuecomment-1846595777
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of this, adding `INTROSPECTION_SCANNER_ENV` to `makeFlags` should also work. Thanks for looking at this!
