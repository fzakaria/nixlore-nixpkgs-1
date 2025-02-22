From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: init module
Date: Sat, 22 Feb 2025 14:28:38 +0000
Message-ID: <383409.c2676235826@nixpkgs.nixlore.dev>
In-Reply-To: <383409@nixpkgs.nixlore.dev>
References: <383409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383409#issuecomment-2676235826
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh weird, feel free to. I'll look into it in the meantime and send a PR
fixing it

A sábado, 22/02/2025, 13:05, Kevin Cox ***@***.***> escreveu:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> On nixos/tests/cross-seed.nix
> <https://github.com/NixOS/nixpkgs/pull/383409#discussion_r1966512464>:
>
> This test doesn't pass.
>
> machine # [   10.419320] systemd[1]: Starting cross-seed...
> machine # [   10.437608] (re-start)[974]: cross-seed.service: Failed to set up mount namespacing: /var/lib/cross-seed/output: No such file or directory
> machine # [   10.438795] (re-start)[974]: cross-seed.service: Failed at step NAMESPACE spawning /nix/store/j251ng8xbw97sglf6nlxf778lsr1jvi5-unit-script-cross-seed-pre-start/bin/cross-seed-pre-start: No such file or directory
> machine # [   10.441525] systemd[1]: cross-seed.service: Control process exited, code=exited, status=226/NAMESPACE
> machine # [   10.443213] systemd[1]: cross-seed.service: Failed with result 'exit-code'.
> machine # [   10.444410] systemd[1]: Failed to start cross-seed.
>
> Probably we should just delete the test for now then we can add it back in
> when it works?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/383409#pullrequestreview-2634798497>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABYZLTBO3MDOOUVIAFI2YZT2RBYX7AVCNFSM6AAAAABXOPLAO2VHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDMMZUG44TQNBZG4>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
