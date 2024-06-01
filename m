From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: add `--verbose` to build flags
Date: Sat, 01 Jun 2024 06:11:15 +0000
Message-ID: <312954.c2143315913@nixpkgs.nixlore.dev>
In-Reply-To: <312954@nixpkgs.nixlore.dev>
References: <312954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312954#issuecomment-2143315913
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice idea as an opt-in; but bad as forced-in.

Perhaps something like an ENV_VAR, that can be read in impure mode, using an override can rebuild a lot of packges
