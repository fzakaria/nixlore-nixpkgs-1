From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.5.1 -> 0.5.2
Date: Tue, 19 Nov 2024 05:23:51 +0000
Message-ID: <356353.c2484735498@nixpkgs.nixlore.dev>
In-Reply-To: <356353@nixpkgs.nixlore.dev>
References: <356353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356353#issuecomment-2484735498
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing that. The diff clarified why changed the result.

I have initially created this PR just after merging https://github.com/NixOS/nixpkgs/pull/349360, then master branch did not include https://github.com/NixOS/nixpkgs/pull/356415.

Anyway this `useFetchCargoVendor` much helped me, thank you! :pray:
