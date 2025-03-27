From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: Fails to launch due to egl dri2 error
Date: Thu, 27 Mar 2025 20:36:13 +0000
Message-ID: <391260.c2759418513@nixpkgs.nixlore.dev>
In-Reply-To: <391260@nixpkgs.nixlore.dev>
References: <391260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391260#issuecomment-2759418513
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm tracking this down in #393609. ~~It's being rather stubborn.~~

EDIT: That PR fixes the error. (The console error still appears on wayland but the window is fine. It does not appear on x11 anymore)
