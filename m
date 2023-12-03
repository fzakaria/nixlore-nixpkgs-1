From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Sun, 03 Dec 2023 12:21:01 +0000
Message-ID: <271847.c1837464444@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-1837464444
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also tested with Audacity and got similar results.

EDIT: I just retested with audacity, and I'm getting a different result now. When using the External Audio interface I'm getting an "Invalid sample rate" Error (Error code -9997). Internal Mic seems to be working now, at leas in Audacity.
Issue is still the same with Discord though.

Also, to be clear, the tests with audacity I mentioned earlier were done when the I first noticed the Issue
