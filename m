From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs-macport hangs during dumping (`temacs`)
Date: Sat, 10 Aug 2024 19:29:00 +0000
Message-ID: <333731.c2282254120@nixpkgs.nixlore.dev>
In-Reply-To: <333731@nixpkgs.nixlore.dev>
References: <333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333731#issuecomment-2282254120
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, no antivirus or anything else on the ARM MacBook used in my report. (The intel MacBook I also experience this problem does have the lovely CrowdStrike antivirus on it, but the ARM most certainly does not.)

The system is dead quiet when this happens. As the linked sample gist shows, temacs in particular is doing nothing, it seems to be suspended waiting to receive some kind of message, but I’m pretty ignorant about these things.

Did I choose the wrong issue type? Why have you closed it?
