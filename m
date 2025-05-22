From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Thu, 22 May 2025 09:08:08 +0000
Message-ID: <409441.c2900465743@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2900465743
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah! So we have our culprit! The desktop portal is crashing while taking the screenshot. I'll create an issue upstream about this.

Disclaimer: I don't understand very well these logs, so I trust you on that, but I have two questions:

If I just selected the window mode, but I didn't get the chance to select any window for the actual screenshot, why is it taking a screenshot already?

If we have the exact same version of desktop portal, why is mine crashing while taking the screenshot and yours is not? Could it be related directly to GPU drivers? (I have nvidia drivers).
