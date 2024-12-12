From: "jspiers" <jspiers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: exclude apple code signatures when unpacking DMG with 7zz
Date: Thu, 12 Dec 2024 04:12:43 +0000
Message-ID: <364450.c2537773647@nixpkgs.nixlore.dev>
In-Reply-To: <364450@nixpkgs.nixlore.dev>
References: <364450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364450#issuecomment-2537773647
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this is a follow-up to changes introduced in #361912 to allow `7zz` to extract the DMG on `x86_64-darwin` in the first place.
