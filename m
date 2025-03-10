From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 133.0.6943.141 -> 134.0.6998.35
Date: Mon, 10 Mar 2025 15:38:55 +0000
Message-ID: <388602.c2711017240@nixpkgs.nixlore.dev>
In-Reply-To: <388602@nixpkgs.nixlore.dev>
References: <388602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388602#issuecomment-2711017240
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> has been failing to auto-update `google-chrome` for months now

oh I was wondering why it doesn't open PR for google-chrome anymore.

> You might want to fix that. Should be an easy enough fix.

Humm, it seems like `ryantm` bot's environment is a lot minimal. All of us have `uuidgen` in PATH, no wonder why we couldn't detect it.
