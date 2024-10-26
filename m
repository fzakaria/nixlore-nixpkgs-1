From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucola: init at 0.4.1
Date: Sat, 26 Oct 2024 09:55:05 +0000
Message-ID: <341286.r2397094079@nixpkgs.nixlore.dev>
In-Reply-To: <341286@nixpkgs.nixlore.dev>
References: <341286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341286#pullrequestreview-2397094079
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The following suggestions below are necessary in order to build rucola on darwin.

Not sure why but the 
`test io::file_tracker::tests::test_watcher_rename` test fails.
Any ideas?
