From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: Add pyperclip dependency
Date: Wed, 01 Nov 2023 06:54:17 +0000
Message-ID: <264682.r1707665951@nixpkgs.nixlore.dev>
In-Reply-To: <264682@nixpkgs.nixlore.dev>
References: <264682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264682#pullrequestreview-1707665951
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems a bit arbitrary, but I guess it's fine, for now.
I think we should really add some `qutebrowser.override` mechanism to select which userscripts you want and add the correct dependencies.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
