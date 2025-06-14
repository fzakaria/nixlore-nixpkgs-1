From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: Doesn't properly show fractional part of memory usage of processes
Date: Sat, 14 Jun 2025 15:13:01 +0000
Message-ID: <414830.c2972825470@nixpkgs.nixlore.dev>
In-Reply-To: <414830@nixpkgs.nixlore.dev>
References: <414830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414830#issuecomment-2972825470
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if there will be someone searching for the same issue, solution is setting `LC_CTYPE=en_US.UTF-8`
EDIT: It's fixed
