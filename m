From: "btlogy" <btlogy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jitsi Breakout rooms missing
Date: Wed, 11 Feb 2026 13:07:52 +0000
Message-ID: <330169.c3884337435@nixpkgs.nixlore.dev>
In-Reply-To: <330169@nixpkgs.nixlore.dev>
References: <330169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330169#issuecomment-3884337435
X-GitHub-Login: btlogy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is issue was present for me in nixos 25.05.20260102.ac62194 and is still relevant with nixos 25.11.20260207.23d72da!

Maybe this this line found in the logs of both of those setup when I restart `jicofo` can give us a clue:
```
jicofo-start[<pid>]: INFO: No breakout room component discovered.
```
Likely coming from [here](https://github.com/jitsi/jicofo/blob/04aab6e281d4961357b0ff5ce9e726de28766199/jicofo/src/main/kotlin/org/jitsi/jicofo/xmpp/ConferenceIqHandler.kt#L256).
