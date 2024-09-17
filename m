From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Tue, 17 Sep 2024 21:45:05 +0000
Message-ID: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As was already noted in https://github.com/NixOS/nixpkgs/pull/342338, the name of the `--use-remote-sudo` flag is very confusing. It has nothing to do with "remote" stuff. It just runs sudo only when this is required, i.e., when activating a new profile (running an activation script).

There are 2 approaches to this: rename the existing flag by introducing a breaking change, or add a new flag/alias to the existing one (and probably deprecating the old one). We should discuss which approach is better and which name would be a better representation of the flag's behavior. As a result, the documentation (https://github.com/NixOS/nixpkgs/pull/342338) would have to use the new name instead.

CC @Aleksanaa @cafkafk @SigmaSquadron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342657
