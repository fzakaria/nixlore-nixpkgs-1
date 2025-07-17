From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 7 -> 9
Date: Thu, 17 Jul 2025 06:44:55 +0000
Message-ID: <415674.c3082796402@nixpkgs.nixlore.dev>
In-Reply-To: <415674@nixpkgs.nixlore.dev>
References: <415674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415674#issuecomment-3082796402
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This update to version 9 does not fully fix #423168, the reported version is only listed as 8 in the application. However, due to the new " additional video loading animation and game" it is quite a bit easier to determine that you are on version 9.

@Airradda you can also look in the files that are in the same derivation as the program, you can see there is a file that has the actual version number in it
