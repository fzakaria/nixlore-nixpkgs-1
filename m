From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kime
Date: Mon, 11 Nov 2024 22:09:45 +0000
Message-ID: <355070.c2469168861@nixpkgs.nixlore.dev>
In-Reply-To: <355070@nixpkgs.nixlore.dev>
References: <355070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355070#issuecomment-2469168861
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected, and ba83a0dba006b4e587dcdd9601adfbb5e0b18061 was the first bad commit.
