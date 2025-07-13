From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: 0.2.11 -> 0.2.12
Date: Sun, 13 Jul 2025 21:28:58 +0000
Message-ID: <423059.r3014316472@nixpkgs.nixlore.dev>
In-Reply-To: <423059@nixpkgs.nixlore.dev>
References: <423059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423059#pullrequestreview-3014316472
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit messages aren't conforming to our convention yet.

Both need to start with the package name followed by ":". The update should then only contain "old_version -> new_version", no extra words such as "bump". There's tooling depending on that.
