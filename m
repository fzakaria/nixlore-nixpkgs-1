From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sat, 23 Mar 2024 11:20:06 +0000
Message-ID: <281975.c2016457728@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-2016457728
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'd love to debug it, but as a layperson, there isn't much i can do. the application doesn't have any apparent flags or environment variables to help with debugging, and there are no useful log messages emitted (nor any beyond what i've sent here already), and what you've suggested so far is:

- checking that the `/status` page shows that the device is connected. what i think you're alluding to is that if this page shows the device is connected, trezor-suite should be able to see it. **this is not the case** - even though the `/status` page shows a connected device, the application continues to be unresponsive.
- "try the <new month> update". this is, IMO, not a useful suggestion, without having any sort of relevant fix applied to the tree used to build that new version.

i would love to see, either:

- this issue get addressed, or
- this broken application removed from `nixpkgs`
