From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sat, 12 Dec 2026 13:22:28 +0000
Message-ID: <582335.c7652334682@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-7652334682
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth, since your review, the PR no longer packages a browser: `t3code` now uses the nixpkgs `chromium` package. I think the browser rules now apply to `chromium` and not to `t3code`. Can you re-review, or dismiss the change request if you agree?
