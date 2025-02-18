From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Tue, 18 Feb 2025 01:50:34 +0000
Message-ID: <378845.c2664427815@nixpkgs.nixlore.dev>
In-Reply-To: <378845@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2664427815
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a missing dep, related to xorg so could be because im running it under wayland or xwayland, ill have to check tonight.

i also noticed there aren't any additional provided dependencies, might you have some packages installed manually which are getting used?
