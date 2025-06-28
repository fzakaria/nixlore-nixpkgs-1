From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 12:28:27 +0000
Message-ID: <420675.c3015221737@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3015221737
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought of doing that. But I was hoping this granularity would allow for an easier review process (before and after this merge)

Also, each `remove lib.platforms.all` commit has an explanation next to it, or is it all clear on its own why I did what I did?
