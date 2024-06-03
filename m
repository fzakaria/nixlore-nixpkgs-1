From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sturmflut: init at 0-unstable-2023-04-25
Date: Mon, 03 Jun 2024 14:51:13 +0000
Message-ID: <316460.c2145405035@nixpkgs.nixlore.dev>
In-Reply-To: <316460@nixpkgs.nixlore.dev>
References: <316460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316460#issuecomment-2145405035
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I submitted an upstream patch (TobleMiner/sturmflut#13) for darwin support, but am not really able to test it as I don't have a darwin device.

I also put a version of this PR that builds the patched sturmflut at https://github.com/zebreus/nixpkgs/tree/test-sturmflut-darwin . Can you try if it compiles and works on your machine? 

`nix build github:zebreus/nixpkgs/test-sturmflut-darwin#sturmflut --print-build-logs`
