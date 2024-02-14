From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 24.2.0 -> 24.2.1
Date: Wed, 14 Feb 2024 07:32:39 +0000
Message-ID: <288539.c1943218499@nixpkgs.nixlore.dev>
In-Reply-To: <288539@nixpkgs.nixlore.dev>
References: <288539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288539#issuecomment-1943218499
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao, looks like they still fail, do they?
But I don't understand why.
Nothing changed from 24.2.0 to 24.2.1 that could have caused this...
I tried to play everything that is done in the test manually with a fresh session with `QOwnNotes --session test --clear-settings`, and I can see the QOwnNotes window with the version number in the end. I can even see the same warnings in the CLI, like in the test. ️🤷🏻
