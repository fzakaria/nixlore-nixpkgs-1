From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Mon, 13 Jan 2025 18:37:36 +0000
Message-ID: <373273.c2587914669@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2587914669
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think the backend for niri as the host window manager is libseat/seatd.
Perhaps the mesa version is causing this. 
@sodiboo I am not currently running niri or have it configured. Could you take a look at updating the mesa version for niri? If possible
