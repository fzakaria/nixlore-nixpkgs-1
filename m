From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vencord: 1.9.5 -> 1.10.1
Date: Mon, 02 Sep 2024 17:50:24 +0000
Message-ID: <332423.c2325150549@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423#issuecomment-2325150549
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is odd. I wonder if `leaveDotGit` makes the source drv hash unstable? Because it definitely built fine for me before, but now it fails (after I gced the source)
