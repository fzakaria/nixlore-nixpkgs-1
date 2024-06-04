From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Tue, 04 Jun 2024 07:08:32 +0000
Message-ID: <310505.c2146769585@nixpkgs.nixlore.dev>
In-Reply-To: <310505@nixpkgs.nixlore.dev>
References: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505#issuecomment-2146769585
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://git.moritzboeh.me/moritz/synology-drive-vm this one. I am no expert in the matter (I'm trying to contribute to the issue resolution, since I really need it 😅), I expect it to build a vm with my current NixOS status, so that I can try to run the client and report back errors, did I get that right?

Regarding the building of the VM image: This is just a very simple VM with KDE under Wayland with synology drive client installed. You can try starting the client there. For me this was working as expected.
