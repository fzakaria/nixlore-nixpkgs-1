From: "juliamertz" <juliamertz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptakube: init at 1.11.10
Date: Thu, 26 Jun 2025 11:44:25 +0000
Message-ID: <407913.c3008196612@nixpkgs.nixlore.dev>
In-Reply-To: <407913@nixpkgs.nixlore.dev>
References: <407913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407913#issuecomment-3008196612
X-GitHub-Login: juliamertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback! i'll get to it soon.

> Is it possible to add a simple passthru test, for example a version tester? Just to make sure the extracted binary also starts up well.

Sadly this isn't possible yet since the binary just opens a GUI (which is a [tauri](https://tauri.app/) app), when it can't find a display server it immediately crashes which makes it hard to test.
