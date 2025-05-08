From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpdf2: 2.8.2 -> 2.8.3
Date: Thu, 08 May 2025 06:59:52 +0000
Message-ID: <404863.c2861991769@nixpkgs.nixlore.dev>
In-Reply-To: <404863@nixpkgs.nixlore.dev>
References: <404863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404863#issuecomment-2861991769
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build error is because open-webui is pinned to fpdf version 2.8.2, even in newer versions. How should we handle this?

https://github.com/open-webui/open-webui/blob/a3bb7df61058e690a76cebb7681bd5390e77d226/pyproject.toml#L71
