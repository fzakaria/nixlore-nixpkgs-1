From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-reader: init at 0-unstable-2025-08-29
Date: Sun, 07 Sep 2025 14:29:50 +0000
Message-ID: <418857.c3263815329@nixpkgs.nixlore.dev>
In-Reply-To: <418857@nixpkgs.nixlore.dev>
References: <418857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418857#issuecomment-3263815329
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try building this before pushing?

Your version bump requires several dependencies. Without those, the build fails. So far, I've found them to be `gumbo`, `harfbuzz`, `jbig2dec`, `libjpeg.dev`, `openjpeg.dev`, `leptonica`, `tesseract`. And I'm trying to understand what it needs libclang for.

Also, since you seem to be adding new first-party cosmic packages, could you close this PR and add `cosmic-reader` in #440950?
