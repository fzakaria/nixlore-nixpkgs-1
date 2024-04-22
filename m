From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-sound: init & add to Lomiri
Date: Mon, 22 Apr 2024 20:08:07 +0000
Message-ID: <305127.c2070864205@nixpkgs.nixlore.dev>
In-Reply-To: <305127@nixpkgs.nixlore.dev>
References: <305127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305127#issuecomment-2070864205
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, lomiri VM test is seemingly consistently failing on aarch64 ofborg when it tries to use OCR on indicator-client. That app behaves pretty inconsistently with only a keyboard so it kind of sucks for this kind of testing, but it *used* to work well enough in previous runs. Might be better to put some time into that ydotool module PR, so I can rewrite the indicator part of the test to not have to rely on indicator-client…
