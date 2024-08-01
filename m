From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] analyzeMFT: init at 4.0.0
Date: Thu, 01 Aug 2024 21:00:10 +0000
Message-ID: <331325.c2263983213@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325#issuecomment-2263983213
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikeHorn-git The binary is available from [nixd](https://search.nixos.org/packages?channel=24.05&show=nixd&from=0&size=50&sort=relevance&type=packages&query=nixf-tidy). But you can also just look at the "Files Changed" tab at the top of this page and see the inline comment from the tool saying `attrset is not necessary to be ``rec``ursive`. So just remove the `rec` and that should be enough.
