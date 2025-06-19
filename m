From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: 2025.607.0 -> 2025.616.0-tachyon
Date: Thu, 19 Jun 2025 20:51:32 +0000
Message-ID: <418260.c2989128763@nixpkgs.nixlore.dev>
In-Reply-To: <418260@nixpkgs.nixlore.dev>
References: <418260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418260#issuecomment-2989128763
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do, it should ideally become a separate package, something like discord and discord-canary. Tachyon is like a beta version of lazer, it has experimental features like a new garbage collector that should reduce lag, thus it should be opt-in as to not make every user be a beta tester.
