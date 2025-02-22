From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Sat, 22 Feb 2025 18:55:10 +0000
Message-ID: <380991.c2676349700@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#issuecomment-2676349700
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, as the underlying reason(s) for this revert where fixed by #382497 and #383706.

> I see some weird behavior with notifications when clicking on them, the app kinda breaks and requires you to press escape while using the app to fix it with `electron_34-bin`. Do you have any idea what could it be?

No idea, no, sorry. Feel free to open a new issue, but don't put your hopes up too high. Electron is an inherently fragile ecosystem, and it's often extremely difficult to reproduce issues.

In any case, thank you all!
