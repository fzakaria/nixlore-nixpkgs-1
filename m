From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services: thinkfan: run with realtime priority
Date: Thu, 24 Apr 2025 07:19:22 +0000
Message-ID: <400282.c2826621225@nixpkgs.nixlore.dev>
In-Reply-To: <400282@nixpkgs.nixlore.dev>
References: <400282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400282#issuecomment-2826621225
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paepckehh I have incorporated your suggestions with comments.

According to the manpages, I believe you meant `OOMScoreAdjust = -1000`.
