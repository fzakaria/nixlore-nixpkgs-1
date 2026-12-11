From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 18:56:35 +0000
Message-ID: <582335.c7631344530@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-7631344530
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with merging with `chromium` as the default—right now we're shipping Electron anyway, and if anything I can revisit changing the default in #555814 (the CLI split PR). Left one small suggestion on `enableBrowser` vs `browser = null` below.
