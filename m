From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: 1.6.9 -> 1.6.11
Date: Sun, 27 Jul 2025 08:38:32 +0000
Message-ID: <425435.c3124234723@nixpkgs.nixlore.dev>
In-Reply-To: <425435@nixpkgs.nixlore.dev>
References: <425435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425435#issuecomment-3124234723
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests.version = testers.testVersion { ...}` could be used instead of that custom version check.
