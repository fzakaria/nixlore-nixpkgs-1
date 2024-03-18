From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document makeDesktopItem
Date: Mon, 18 Mar 2024 16:25:32 +0000
Message-ID: <294019.c2004378731@nixpkgs.nixlore.dev>
In-Reply-To: <294019@nixpkgs.nixlore.dev>
References: <294019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294019#issuecomment-2004378731
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there can be some problems with using absolute paths for the `Exec` key (https://github.com/NixOS/nixpkgs/pull/68035), so I've removed the mention of absolute paths for now.
