From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: `Exec` of `.desktop` file point to wrong path
Date: Sat, 24 May 2025 09:52:48 +0000
Message-ID: <410444.c2906713790@nixpkgs.nixlore.dev>
In-Reply-To: <410444@nixpkgs.nixlore.dev>
References: <410444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410444#issuecomment-2906713790
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/NixOS/nixpkgs/pull/410461
The issue was with the fact that in bash if you want to have the raw string `${SOMETHING}`, you have to do `\${SOMETHING}`, because, `${SOMETHING}` expands to the value of the `SOMETHING` variable.
