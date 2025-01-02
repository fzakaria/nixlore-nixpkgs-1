From: "nadrog" <nadrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Thu, 02 Jan 2025 10:45:00 +0000
Message-ID: <361163.c2567577387@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-2567577387
X-GitHub-Login: nadrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this works!

On Thu, Jan 2, 2025 at 7:46 AM Jan Tojnar ***@***.***> wrote:

> Yeah, imperative modification of system-wide systemd services will not
> work on NixOS. In this case, the following NixOS option might help.
>
>     systemd.services.gnome-remote-desktop = {
>       wantedBy = [ "graphical.target" ];
>     };
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-2567342119>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABXQ477M7HDR4ZMXEH25LHD2ITOF5AVCNFSM6AAAAABS36YX4SVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDKNRXGM2DEMJRHE>
> .
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
