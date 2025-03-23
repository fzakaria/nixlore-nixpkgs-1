From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Sun, 23 Mar 2025 22:51:03 +0000
Message-ID: <392260.c2746524434@nixpkgs.nixlore.dev>
In-Reply-To: <392260@nixpkgs.nixlore.dev>
References: <392260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392260#issuecomment-2746524434
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Thank you for your suggestions, I have implemented the license change.

Since there were quite some PRs merged into upstream which make building easier (cmake, versions, etc - also one of my own fixes which I need to be there, https://github.com/kaoh/globalplatform/pull/101), I kind of don't want to pull in a whole range of PRs as separate patches, and would instead suggest to build this unreleased version. What do you think?
