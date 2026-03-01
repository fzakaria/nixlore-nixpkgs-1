From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Sun, 01 Mar 2026 21:49:40 +0000
Message-ID: <399610.c3981101065@nixpkgs.nixlore.dev>
In-Reply-To: <399610@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#issuecomment-3981101065
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 3.1.0 today. Now there is no need to separately build keytar.

Update script now does not work because Z-Library enabled web crawler protection, but I did not remove it in case it may work in the future.
