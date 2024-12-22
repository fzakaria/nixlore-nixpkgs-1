From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/fcitx5: add assertion message
Date: Sun, 22 Dec 2024 20:05:37 +0000
Message-ID: <351646.c2558580455@nixpkgs.nixlore.dev>
In-Reply-To: <351646@nixpkgs.nixlore.dev>
References: <351646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351646#issuecomment-2558580455
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? If fcitx_test.out did not exist, I would expect the test to fail at `file_content = machine.succeed("cat ${user.home}/fcitx_test.out")` instead of passing through and throwing the assertion error at the next line (https://github.com/NixOS/nixpkgs/runs/32108566210)
