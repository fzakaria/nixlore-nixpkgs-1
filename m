From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntpd-rs: migrate to by-name & add updateScript, 1.2.0 -> 1.2.2
Date: Sat, 20 Jul 2024 02:06:57 +0000
Message-ID: <327441.c2240846236@nixpkgs.nixlore.dev>
In-Reply-To: <327441@nixpkgs.nixlore.dev>
References: <327441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327441#issuecomment-2240846236
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having disabled the failing tests now new tests failed on ofborg. Disabling testsuite. We always had some flaky tests in ntpd-rs. Upstream needs to fix this before we can enable it again.
