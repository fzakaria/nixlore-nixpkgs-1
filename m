From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Thu, 28 Nov 2024 06:48:31 +0000
Message-ID: <359123.c2505375815@nixpkgs.nixlore.dev>
In-Reply-To: <359123@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#issuecomment-2505375815
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flutterPackages-source.v3_19` fails to build which causes other failures, 3.19 fails because its Dart version doesn't support a 64k page size which my system uses so the failure can be ignored.
