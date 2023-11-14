From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-preview: init at 0.9.0
Date: Tue, 14 Nov 2023 07:05:38 +0000
Message-ID: <267362.c1809648970@nixpkgs.nixlore.dev>
In-Reply-To: <267362@nixpkgs.nixlore.dev>
References: <267362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267362#issuecomment-1809648970
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was caused by IFD in `mkYarnPackage`... Fixed now
