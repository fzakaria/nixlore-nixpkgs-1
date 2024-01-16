From: "PhilT" <PhilT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamemode is unable to change the processor scheduler
Date: Tue, 16 Jan 2024 14:00:27 +0000
Message-ID: <280976.c1893798880@nixpkgs.nixlore.dev>
In-Reply-To: <280976@nixpkgs.nixlore.dev>
References: <280976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280976#issuecomment-1893798880
X-GitHub-Login: PhilT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can also be verified with `gamemoded -t`:

```
: Loading config
Loading config file [/nix/store/c9a9kpq0w0cq3j550iblb8r7jj3xpsrn-gamemode-1.8.1/share/gamemode/gamemode.ini]
Loading config file [/etc/gamemode.ini]
: Running tests

:: Basic client tests
:: Passed

:: Dual client tests
gamemode request succeeded and is active
Quitting by request...
:: Passed

:: Gamemoderun and reaper thread tests
...Waiting for child to quit...
...Waiting for reaper thread (reaper_frequency set to 5 seconds)...
:: Passed

:: Supervisor tests
:: Passed

:: Feature tests
::: Verifying CPU governor setting
ERROR: Governor was not set to performance (was actually powersave)!
::: Failed!
::: Verifying Scripts
::: Passed (no scripts configured to run)
::: Verifying GPU Optimisations
::: Passed (gpu optimisations not configured to run)
::: Verifying renice
::: Passed (no renice configured)
::: Verifying ioprio
::: Passed
ERROR: :: Failed!
: Tests Failed!
```
