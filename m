From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Mon, 07 Dec 2026 06:40:28 +0000
Message-ID: <595331.c7474090302@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7474090302
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207064028.tzqq2suRT4s7fots2WtgFYnfVlYNsEDjah__rJl5hMQ@z>

> this part, the `codesign` binary provided by nixpkgs's `darwin.sigtool` does not implement the `--display` flag

Does this work? https://github.com/ilya-fedin/tdesktop/commit/2076fb3173ca7727f5394338827fdfca3c034790.patch
