From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seppo: 0-unstable-2025-06-03 -> 0-unstable-2025-07-06 & add updateScript and NGI team
Date: Mon, 07 Jul 2025 10:19:02 +0000
Message-ID: <423163.c3044339535@nixpkgs.nixlore.dev>
In-Reply-To: <423163@nixpkgs.nixlore.dev>
References: <423163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423163#issuecomment-3044339535
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small word of caution: Automatically updating seppo may not be a good idea, as in my testing I've had some issues with the latest source building successfully but being broken when actually in use. The version I pinned for the package was the latest declared-stable release from the seppo downloads. (The unstable version being because the are multiple stable releases with the same version number but different commits. It's... a bit strange.)

With that said, I'll go ahead and test this version once I get the chance.
