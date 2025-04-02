From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: rename to signal-desktop-bin
Date: Wed, 02 Apr 2025 19:02:24 +0000
Message-ID: <395301.c2773450046@nixpkgs.nixlore.dev>
In-Reply-To: <395301@nixpkgs.nixlore.dev>
References: <395301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395301#issuecomment-2773450046
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teutat3s @flokli This PR does not replace `signal-desktop` with `signal-desktop-source` – the alias still points to the `signal-desktop-bin` with a warning that it will at some point be changed. I agree that much more testing is required before the actual switch. I don't even know if the source variant works on darwin.

Ok, thanks for the clarification.
