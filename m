From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2023.10.0 -> 2024.1.5
Date: Sun, 10 Mar 2024 00:31:49 +0000
Message-ID: <286467.c1987024190@nixpkgs.nixlore.dev>
In-Reply-To: <286467@nixpkgs.nixlore.dev>
References: <286467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286467#issuecomment-1987024190
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pkel Is it safe to `backport-23.11` this update?

I'd say yes, per [Contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases):

> In addition, major package version updates with breaking changes are also acceptable for:
>
>    ✔️ Services that would fail without up-to-date client software, such as spotify, steam, and discord
