From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused lib (and other) arguments
Date: Fri, 26 Jul 2024 13:11:05 +0000
Message-ID: <327801.c2252735625@nixpkgs.nixlore.dev>
In-Reply-To: <327801@nixpkgs.nixlore.dev>
References: <327801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327801#issuecomment-2252735625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused arguments _are_ observable with `functionArgs` so we have reason to be careful about this in the `lib` tests, but these parameters are genuinely unused. :+1:
