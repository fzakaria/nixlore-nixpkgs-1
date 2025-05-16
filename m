From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: Automatically label CI changes for backport to 25.05
Date: Fri, 16 May 2025 21:22:54 +0000
Message-ID: <407703.c2887699798@nixpkgs.nixlore.dev>
In-Reply-To: <407703@nixpkgs.nixlore.dev>
References: <407703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407703#issuecomment-2887699798
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed the automatically applied backport label for 24.11 here, because this label would still be present on the 25.05 branch. Thus CI changes would be marked for backport to 25.05 on master and then for backport to 24.11 on the backport PR.

I don't think this is true: https://github.com/NixOS/nixpkgs/blob/789c4d1589e5b11c626d7e234819b3f29887c3eb/.github/workflows/backport.yml#L40
