From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add giflib build dependency
Date: Sun, 17 Mar 2024 20:25:38 +0000
Message-ID: <296681.c2002606354@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681#issuecomment-2002606354
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, I've been thus far able to build Bruno on Darwin machines. The docs indicate `giflib` and others are optional, but perhaps they are required the way Bruno is using them. I'm tempted to say "why not" even if `giflib` is optional, but I'd still ideally like to reproduce the failure you are getting.
