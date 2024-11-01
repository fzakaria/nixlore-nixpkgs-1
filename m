From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_marp-cli_3.4.0_=E2=86=92_4.0.0?=
Date: Fri, 01 Nov 2024 17:28:09 +0000
Message-ID: <351203.c2452283105@nixpkgs.nixlore.dev>
In-Reply-To: <351203@nixpkgs.nixlore.dev>
References: <351203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351203#issuecomment-2452283105
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marp-cli does not use yarn anymore, so we can use the [standard nixpkgs npm packaging](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#adding-and-updating-javascript-packages-in-nixpkgs-javascript-adding-or-updating-packages) and remove the old one.
