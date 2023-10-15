From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Sun, 15 Oct 2023 22:17:07 +0000
Message-ID: <261285.c1763519124@nixpkgs.nixlore.dev>
In-Reply-To: <261285@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#issuecomment-1763519124
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not specifically for this instance or event, but I wonder: could we have a mechanism to add `--exclude=<…>` args to the extraction, and so prevent these files ever being expanded and written to disk all?
