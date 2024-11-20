From: "gustavomedeiross" <gustavomedeiross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Wed, 20 Nov 2024 01:09:32 +0000
Message-ID: <355486.c2487096620@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2487096620
X-GitHub-Login: gustavomedeiross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was indeed running on macOS 14 - I just updated to Sequoia 15.1, but the problem persists. This is probably related to the fact that I don't have `/private/var/select/developer_dir` (but neither `/private/var/db/xcode_select_link` 🤔 so there must be something wrong with my setup, idk).

Anyway, thanks for the help so far!
