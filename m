From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Sun, 15 Oct 2023 22:23:12 +0000
Message-ID: <261285.c1763520788@nixpkgs.nixlore.dev>
In-Reply-To: <261285@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#issuecomment-1763520788
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding something like that to `fetchzip` would be pretty cool, yes.
The main difficulty would probably be, that we have a lot of extraction handlers/hooks for different archives.

Meaning, each one of those would need to get patched.

Maybe in the long-term? :)
