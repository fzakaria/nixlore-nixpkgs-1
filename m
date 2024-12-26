From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Thu, 26 Dec 2024 15:50:39 +0000
Message-ID: <355486.c2562903000@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2562903000
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woile  Try `DEVELOPER_DIR= git commit`.

There's an issue in https://github.com/NixOS/nixpkgs/issues/358795.
