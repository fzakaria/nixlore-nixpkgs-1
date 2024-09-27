From: "jtszalay" <jtszalay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 3.77.0 -> 3.82.1
Date: Fri, 27 Sep 2024 06:59:43 +0000
Message-ID: <342847.c2378540512@nixpkgs.nixlore.dev>
In-Reply-To: <342847@nixpkgs.nixlore.dev>
References: <342847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342847#issuecomment-2378540512
X-GitHub-Login: jtszalay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to get 3.82.1 in:

https://github.com/buildkite/agent/releases/tag/v3.77.0

> This version of the agent has an issue which causes agents to intermittently disconnect for several minutes
This results in jobs failing with "agent lost" (status code -1).
Please use [v3.82.1](https://github.com/buildkite/agent/releases/tag/v3.82.1) or later. See https://github.com/buildkite/agent/pull/3005 for more info.
