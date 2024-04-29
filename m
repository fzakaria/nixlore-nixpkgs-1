From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Mon, 29 Apr 2024 20:55:58 +0000
Message-ID: <301821.c2083647218@nixpkgs.nixlore.dev>
In-Reply-To: <301821@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#issuecomment-2083647218
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now you'll just be able to run `singe <gamename>` or `hypseus <gamename>` without manual calls to `hypseus.bin`
>
> Only running with hypseus.bin for me, unless I'm missing something:
>
> ```
> ┌───────────────────>
> │keenan in .cache/nixpkgs-review/pr-301821-5 via ❄️  impure (review-shell)
> ❄️ bsh ›
> └─>hypseus singe vldp -framefile /home/keenan/.daphne/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.daphne/singe/johnnyrock/johnnyrock.singe -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse -homedir ~/.daphne/ -datadir ~/.daphne/
> 
> Invalid game selected
> ```
I think it just `singe johnnyrock` (or `hypesus someothergame` for non-singe stuff)
`hypseus` is just a helper to populate all those field needed by `hypseus.bin`
