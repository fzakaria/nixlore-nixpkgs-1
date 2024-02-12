From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-5_1: 5.1.7 -> 5.1.11
Date: Mon, 12 Feb 2024 19:50:51 +0000
Message-ID: <287289.c1939447457@nixpkgs.nixlore.dev>
In-Reply-To: <287289@nixpkgs.nixlore.dev>
References: <287289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287289#issuecomment-1939447457
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2024-24823 and CVE-2024-24824 also affect 5.0.x and there isn't a fixed release for that series, so I suggest removing it from unstable and we're going to have to mark it with `knownVulnerabilities` in 23.11.
