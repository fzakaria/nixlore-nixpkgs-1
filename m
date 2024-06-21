From: "TJesionowski" <TJesionowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gaphor
Date: Fri, 21 Jun 2024 17:11:37 +0000
Message-ID: <291281.c2183131868@nixpkgs.nixlore.dev>
In-Reply-To: <291281@nixpkgs.nixlore.dev>
References: <291281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291281#issuecomment-2183131868
X-GitHub-Login: TJesionowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just need to update gaphor, looks like. Latest version's [pyproject.toml](https://github.com/gaphor/gaphor/blob/2.25.1/pyproject.toml) says it supports the updated dependencies.
