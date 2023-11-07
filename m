From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-browser: init at 117.0.5938.157
Date: Tue, 07 Nov 2023 22:18:27 +0000
Message-ID: <261718.c1800280098@nixpkgs.nixlore.dev>
In-Reply-To: <261718@nixpkgs.nixlore.dev>
References: <261718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261718#issuecomment-1800280098
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I tested the package rebased onto `e7704a1b645c` and `thorium-shell` fails with the same error. I tested locally by adding an input to my config pointing to a local branch of nixpkgs with the latest commit on this PR rebased onto master. Unless I'm missing something, I'm pretty sure this [prevents](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#reviewing-contributions) approval.

It would be helpful if anyone could triage, or perhaps we could get some more input from the dedicated @isabelroses. Eager to see this merged!

Edit: Sorry I feel like I should add that the browser worked fine for me.
