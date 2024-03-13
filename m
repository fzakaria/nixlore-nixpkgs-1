From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_go_1.21.8_=E2=86=92_1.22.1?=
Date: Wed, 13 Mar 2024 05:34:04 +0000
Message-ID: <295511.c1993601447@nixpkgs.nixlore.dev>
In-Reply-To: <295511@nixpkgs.nixlore.dev>
References: <295511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295511#issuecomment-1993601447
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default go 1_22 has been also been merged https://github.com/NixOS/nixpkgs/pull/290212

it just going to take a while before it lands unto unstable, since it requires to ensure that all go packages in nixpkgs build with go_1_22

you can read more about staging workflow

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
