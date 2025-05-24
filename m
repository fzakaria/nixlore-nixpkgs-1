From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kohighlights: remove double wrapping, use pyproject = false
Date: Sat, 24 May 2025 12:19:28 +0000
Message-ID: <410384.c2906804338@nixpkgs.nixlore.dev>
In-Reply-To: <410384@nixpkgs.nixlore.dev>
References: <410384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410384#issuecomment-2906804338
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes of course that is the new way that `pyproject = true` is normally assumed for `buildPythonApplication` right? That part of the diff looks good.

I don't think `dontWrapQtApps = true;` will work (especially on wayland). Investigating.

Edit: I see you added the wrapper flags manually after, diff is good then
