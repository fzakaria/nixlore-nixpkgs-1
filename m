From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] rsync: apply patches for 6 vulnerabilities
Date: Tue, 14 Jan 2025 20:17:29 +0000
Message-ID: <373811.c2591022290@nixpkgs.nixlore.dev>
In-Reply-To: <373811@nixpkgs.nixlore.dev>
References: <373811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373811#issuecomment-2591022290
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how severe the fixes are, but the rebuild amount doesn't look particularly high to me: [...]

It's pretty bad if either the client or server is not trusted.

I can move the target to `release-24.11` like we did on `master` if you think it is acceptable/possible.
