From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.05] [staging] git: 2.50.0 -> 2.50.1
Date: Fri, 11 Jul 2025 19:26:52 +0000
Message-ID: <423647.c3063508537@nixpkgs.nixlore.dev>
In-Reply-To: <423647@nixpkgs.nixlore.dev>
References: <423647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423647#issuecomment-3063508537
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine -- in my view, it falls under the "Minor versions with new functionality, but no breaking changes" which is spoken about [in the documentation](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).

@fabianhjr triggered the 2.49.x -> 2.50.x update for 25.05 with https://github.com/NixOS/nixpkgs/pull/423646.
