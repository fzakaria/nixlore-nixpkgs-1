From: "bugQ" <bugQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Tue, 25 Mar 2025 21:43:05 +0000
Message-ID: <388679.c2752617144@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#issuecomment-2752617144
X-GitHub-Login: bugQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like version 6.5.6 has just been released, with RLBox quietly re-enabled. (Compare https://github.com/BrowserWorks/Waterfox/commits/6.5.6/.mozconfig-x86_64-pc-linux-gnu to https://github.com/BrowserWorks/Waterfox/commits/6.5.5/.mozconfig-x86_64-pc-linux-gnu. It seems they rewrote the entire commit history, sans the commit that disabled RLBox.)
