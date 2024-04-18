From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Thu, 18 Apr 2024 14:55:29 +0000
Message-ID: <305068.r2009148403@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#pullrequestreview-2009148403
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

Not sure if that’s the right directory …

You might consider adding an update-script, but updating by hand is fine if it doesn’t happen that often.

Maybe you also want to expose a separate bin output as a toplevel attribute, because otherwise this app will have a huge runtime closure.
