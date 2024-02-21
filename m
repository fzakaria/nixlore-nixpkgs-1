From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nimlangserver: remove duplicates from lockfile
Date: Wed, 21 Feb 2024 16:49:22 +0000
Message-ID: <288387.c1957272953@nixpkgs.nixlore.dev>
In-Reply-To: <288387@nixpkgs.nixlore.dev>
References: <288387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288387#issuecomment-1957272953
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry Could you review this? It's a follow-up to https://github.com/NixOS/nixpkgs/pull/286806. My previous workaround with `nim_lk` produced duplicated entries in the lock file.
