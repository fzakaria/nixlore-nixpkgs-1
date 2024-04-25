From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free fails to launch
Date: Thu, 25 Apr 2024 06:37:43 +0000
Message-ID: <306602.c2076472951@nixpkgs.nixlore.dev>
In-Reply-To: <306602@nixpkgs.nixlore.dev>
References: <306602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306602#issuecomment-2076472951
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there. Thanks for the report! I cannot reproduce this on my end. (running on wayland)

Looking at the relevant [wiki page](https://nixos.wiki/wiki/Qt), it seems that you could launch the application with `QT_DEBUG_PLUGINS=1` to see where QT looks for the platform plugins. For now, I can't think of anything else I could do with the information provided.
