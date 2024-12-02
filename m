From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 16:12:36 +0000
Message-ID: <361114.r2473112944@nixpkgs.nixlore.dev>
In-Reply-To: <361114@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#pullrequestreview-2473112944
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like an intriguing start.

Requesting changes for:

1. Passing the editorconfig check (no trailing whitespace, looks like)
2. A test

I'm a little surprised that one of the existing wrappers, like [`buildFHSEnv` in particular](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments) don't work for this usecase.
