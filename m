From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: 1.5.0-beta.6-unstable-2024-08-13 -> 1.5.0-beta.7
Date: Thu, 31 Oct 2024 13:33:33 +0000
Message-ID: <351526.c2449856072@nixpkgs.nixlore.dev>
In-Reply-To: <351526@nixpkgs.nixlore.dev>
References: <351526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351526#issuecomment-2449856072
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It just landed in unstable and I gave it a try. Enabled it with `programs.streamcontroller.enable = true`.

journalctl shows the Neo being detected. If I open Streamcontroller it says no deck is connected. If I unplug and plug the deck back in Streamcontroller logs:
`src.backend.DeckManagement.DeckManager:load_hardware_decks:92 - Failed to open deck. Maybe it's already connected to another instance?`

If I use the quit option in the hamburger menu to completely stop Streamcontroller and then run it with sudo it detects the Neo and works correctly! 

Since its rather not great to run it through elevated permissions is there anything that needs to change with the package so it has the correct access to the device?
