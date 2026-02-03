From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doublecmd: Crash when opening Options
Date: Tue, 03 Feb 2026 18:21:52 +0000
Message-ID: <420136.c3842915792@nixpkgs.nixlore.dev>
In-Reply-To: <420136@nixpkgs.nixlore.dev>
References: <420136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420136#issuecomment-3842915792
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was definitely the issue:

> Cannot mix incompatible Qt library (5.15.16) with this library (5.15.17)
