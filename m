From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Wed, 04 Sep 2024 19:16:41 +0000
Message-ID: <328544.c2329797676@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2329797676
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I understand there is no equivalent to `@ofborg eval` for the nixpkgs-vet check?

Since it's "inside" GitHub actions instead of "outside" GitHub Actions, no, it gets fed a revision and it tests that revision only. It's not an active service or a bot in the same way that @ofborg is. It's just a tool that runs and reports.
