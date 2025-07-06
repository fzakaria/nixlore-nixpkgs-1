From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-statuses: init at 0.3.1
Date: Sun, 06 Jul 2025 09:38:50 +0000
Message-ID: <422885.r2991121256@nixpkgs.nixlore.dev>
In-Reply-To: <422885@nixpkgs.nixlore.dev>
References: <422885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422885#pullrequestreview-2991121256
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool seems to mostly work as intended, thank you!

There's a weird issue where I am unable to figure out how to get `--depth` to work, either with ` ` or `=`, but that might be upstream?

nits: 
* all tests would be nice, maybe we could find out whats the issue with gitSetupPhase is here
* `rec` seems to be used for `version` only, maybe a let binding would be sufficient?
* rather then reverting a commit from the latest release via patch, why don't we just package the release before that in nixpkgs until we have rust 1.88? That's just 4 commits and a single day older.
