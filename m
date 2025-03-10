From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-source: init at 7.46.0
Date: Mon, 10 Mar 2025 19:46:59 +0000
Message-ID: <388586.c2711657692@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586#issuecomment-2711657692
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done, it only works for the small emojis though.

Oh, yes. They have a bizarre server‐side “jumbomoji” system. I’m remembering the details now. IIRC it looked like it should be relatively simple to patch the source to avoid that, but failing that it should be easy to port the hack I did in the current binary package over. If you run into issues I can take a look.
