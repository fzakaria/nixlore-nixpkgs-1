From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Fri, 25 Jul 2025 15:48:41 +0000
Message-ID: <419487.c3118845810@nixpkgs.nixlore.dev>
In-Reply-To: <419487@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#issuecomment-3118845810
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think using root user is a blocker to merge this PR?
To me, I would consider using a non-root user to run the service as an
optional idea to investigate.

On Mon, Jul 21, 2025 at 7:51 PM Jordan Williams ***@***.***>
wrote:

> ***@***.**** approved this pull request.
>
> LGTM, thanks for packaging this @Atry <https://github.com/Atry>!
> ------------------------------
>
> In nixos/modules/services/security/timekpr.nix
> <https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2220880218>:
>
> > +  timekprUser = "root";
> +  timekprGroup = "root";
>
> I can double check systemd permissions, but I'm skeptical that running a
> service that manages user processes as anything other than root will be
> effective. The unit file itself looks quite simple, so reproducing it in
> Nix should work well.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/419487#pullrequestreview-3040642076>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAES3OWCOXOAL6Q2QGOL6G33JWRJLAVCNFSM6AAAAAB77Q33COVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTANBQGY2DEMBXGY>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
