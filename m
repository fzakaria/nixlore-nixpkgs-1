From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: never use libpng-apng patch
Date: Fri, 15 Dec 2023 23:48:16 +0000
Message-ID: <274386.r1785061279@nixpkgs.nixlore.dev>
In-Reply-To: <274386@nixpkgs.nixlore.dev>
References: <274386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274386#pullrequestreview-1785061279
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :)

Tested an `ungoogled-chromium` build manually and verified that `apng`s don't flicker anymore.

Also found a rather primitive way to check for this in a VM test, but not sure when I find time for that (busy with too much other stuff).

Anyhow, thanks a lot for the very detailed and helpful issue #274350 and for the fix!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
