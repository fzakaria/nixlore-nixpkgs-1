From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thonny: ModuleNotFoundError: No module named 'distutils'
Date: Sun, 12 Jan 2025 17:00:25 +0000
Message-ID: <354203.c2585834267@nixpkgs.nixlore.dev>
In-Reply-To: <354203@nixpkgs.nixlore.dev>
References: <354203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354203#issuecomment-2585834267
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `distutils` is included in the `setuptools` package in Python versions > 3.12
