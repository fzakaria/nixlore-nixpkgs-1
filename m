From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Sun, 30 Aug 2026 14:04:17 +0000
Message-ID: <356387.c5469142812@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5469142812
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removing pcre from `nim` will also effect the following downstream packages:

- [ ] nitter @erdnaxe @infinidoge (upstream received cease and desist and has ceased development)
- [ ] promexplorer @marcusramberg
- [ ] nimdow @marcusramberg
- [ ] taskopen @winpat (already patched upstream, but not yet released)
