From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.9.1 -> 0.10.3
Date: Sat, 04 Jan 2025 20:13:21 +0000
Message-ID: <370650.c2571400721@nixpkgs.nixlore.dev>
In-Reply-To: <370650@nixpkgs.nixlore.dev>
References: <370650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370650#issuecomment-2571400721
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew it is failing in x86 due to `tests/network_manager/test_darwin.py`. If you want to test it in your x86 device add `tests/network_manager/test_darwin.py` to `disableTestPaths`
