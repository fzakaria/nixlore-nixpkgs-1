From: "ngasull" <ngasull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp - pdf annotation tool can't export pdf (cairo error)
Date: Thu, 19 Dec 2024 10:29:55 +0000
Message-ID: <365575.c2553359879@nixpkgs.nixlore.dev>
In-Reply-To: <365575@nixpkgs.nixlore.dev>
References: <365575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365575#issuecomment-2553359879
X-GitHub-Login: ngasull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to related issues, error happens when exporting a pdf annotated with png files.

xournalpp maintainer [also replied](https://github.com/NixOS/nixpkgs/issues/365575#issuecomment-2545620258) that we might want to update/[patch cairo](https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/595).
