From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 25 Feb 2024 14:10:52 +0000
Message-ID: <284010.c1962953581@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1962953581
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's left here to be done for the merge?

It's not yet in a usable state on Linux. If you are concerned about the Darwin version, In the case that it is stable I guess we could start by merging the Darwin version and merge the linux part  later on.

In regards to Linux there's still some work to do:
- @jansol mentioned that it wouldn't be in a great state for linux until at least 0.125, probably very soon at the rate upstream is moving at.
- we also need to add in the `LD_LIBRARY_PATH` changes @jansol referred to. 
- Even with these changes, I could only get it to load to a white blank window
- native wayland is not working yet for some reason
