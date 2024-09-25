From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build/launch failure: jcm-deepfilternet (easyeffects plugin)
Date: Wed, 25 Sep 2024 18:23:17 +0000
Message-ID: <335551.c2374854926@nixpkgs.nixlore.dev>
In-Reply-To: <335551@nixpkgs.nixlore.dev>
References: <335551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335551#issuecomment-2374854926
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that a known culprit?

Running two processes that want to own a bus name is, yes
But I'm not really sure why another process was running in the background; that should not happen normally
