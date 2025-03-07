From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add keyboardio keyboard support
Date: Fri, 07 Mar 2025 12:42:22 +0000
Message-ID: <344905.c2706358752@nixpkgs.nixlore.dev>
In-Reply-To: <344905@nixpkgs.nixlore.dev>
References: <344905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344905#issuecomment-2706358752
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you aware of that approach?

No, yours seems much cleaner. I would have tried that, had I known.

> Is your solution here better?

Not sure, probably not. If the chrysalis package has all the required udev rules, then there is no point in hand-copying them from complicated-to-explain sources. Also, this set of rules would then likely be maintained.

Do you think it's worth adding your solution as the config option I've declared here? Because if it works for me as well, that's what I'd do.
