From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.3.13.6 -> 23.8.4.69
Date: Sun, 12 Nov 2023 10:21:27 +0000
Message-ID: <263026.c1807082723@nixpkgs.nixlore.dev>
In-Reply-To: <263026@nixpkgs.nixlore.dev>
References: <263026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263026#issuecomment-1807082723
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka Is there a reason we're sticking with LTS? The switch to LTS in #123488 didn't seem to come with any real reasoning, and ClickHouse is evolving pretty quickly / worth keeping up to date on. If anyone has a need for LTS specifically, I'd rather see that as an additional attribute.
