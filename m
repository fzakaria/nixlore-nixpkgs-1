From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] substituteAll: deprecate
Date: Tue, 01 Apr 2025 22:13:16 +0000
Message-ID: <395275.c2770805096@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275#issuecomment-2770805096
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `substituteAllFiles`

https://github.com/search?q=lang%3Anix+substituteAllFiles&type=code

It's used, but not widely. Immediate deprecation sounds good, with removal in 26.05 with the other one.

I don't believe that it's a useful thing to implement and is better implemented as a patch with multiple similar replacements.
