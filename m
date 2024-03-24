From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: init at 2024.3.1
Date: Sun, 24 Mar 2024 21:46:29 +0000
Message-ID: <286487.c2016955608@nixpkgs.nixlore.dev>
In-Reply-To: <286487@nixpkgs.nixlore.dev>
References: <286487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286487#issuecomment-2016955608
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We removed EOL electron versions two days ago in https://github.com/NixOS/nixpkgs/pull/296152, so merging this caused an evaluation error.

Was reverted in #298746 and you'll have to think how to go about reintroducing it.
