From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Wed, 28 May 2025 14:33:51 +0000
Message-ID: <410569.c2916581931@nixpkgs.nixlore.dev>
In-Reply-To: <410569@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#issuecomment-2916581931
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's https://github.com/NixOS/nixpkgs/pull/385637?  This PR only changes the first and the last line, and other lines only have indent changes.  So you should be able to just apply your changes first, then remove the two lines, then format.
