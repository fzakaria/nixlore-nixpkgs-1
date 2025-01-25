From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmctl: 9.11.7 -> 9.11.8
Date: Sat, 25 Jan 2025 07:21:53 +0000
Message-ID: <376561.c2613823016@nixpkgs.nixlore.dev>
In-Reply-To: <376561@nixpkgs.nixlore.dev>
References: <376561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376561#issuecomment-2613823016
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.mattermost.com/about/mattermost-v9-changelog.html#release-v9-11-extended-support-release

> Mattermost v9.11.8 contains critical severity level security fixes.

This fixes MMSA-2025-00428, MMSA-2025-00429, and MMSA-2025-00430, which all have the same root cause in the Boards plugin.
