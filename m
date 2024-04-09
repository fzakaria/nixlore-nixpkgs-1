From: "hertrste" <hertrste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/test-driver: Add Junit XML report creation
Date: Tue, 09 Apr 2024 09:38:29 +0000
Message-ID: <301772.c2044573282@nixpkgs.nixlore.dev>
In-Reply-To: <301772@nixpkgs.nixlore.dev>
References: <301772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301772#issuecomment-2044573282
X-GitHub-Login: hertrste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have refactored the logging facilities to simply allow new loggers and composing them. I have also separated the concerns of logging to the terminal and the old XML creation.

I would argue against using external logging libraries because of our special requirements regarding the subtest and nested calls. Further, I want to avoid changing the existing log output as people may rely on it.

Please have another look.
