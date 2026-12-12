From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix nixos-rebuild-target-host
Date: Sat, 12 Dec 2026 12:53:14 +0000
Message-ID: <601330.c7651924550@nixpkgs.nixlore.dev>
In-Reply-To: <601330@nixpkgs.nixlore.dev>
References: <601330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601330#issuecomment-7651924550
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A nixos-rebuild-ng.tests
warning: ignoring the client-specified setting 'trusted-public-keys', because it is a restricted setting and you are not a trusted user
evaluation warning: The user 'root' has multiple of the options
                    `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
                    & `hashedPasswordFile` set to a non-null value.

                    If multiple of these password options are set at the same time then a
                    specific order of precedence is followed, which can lead to surprising
                    results. The order of precedence differs depending on whether the
                    {option}`users.mutableUsers` option is set.

                    If the option {option}`users.mutableUsers` is
                    `true`, then the order of precedence is as shown
                    below, where values on the left are overridden by values on the right:
                    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`

                    The values of these options are:
                    * users.users."root".hashedPassword: null
                    * users.users."root".hashedPasswordFile: "/nix/store/1xv5dpbdgdy4cjqq0xpch5zjmmynliyr-hashed-password.root"
                    * users.users."root".password: null
                    * users.users."root".initialHashedPassword: ""
                    * users.users."root".initialPassword: null
evaluation warning: The user 'root' has multiple of the options
                    `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
                    & `hashedPasswordFile` set to a non-null value.

                    If multiple of these password options are set at the same time then a
                    specific order of precedence is followed, which can lead to surprising
                    results. The order of precedence differs depending on whether the
                    {option}`users.mutableUsers` option is set.

                    If the option {option}`users.mutableUsers` is
                    `true`, then the order of precedence is as shown
                    below, where values on the left are overridden by values on the right:
                    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`

                    The values of these options are:
                    * users.users."root".hashedPassword: null
                    * users.users."root".hashedPasswordFile: "/nix/store/1xv5dpbdgdy4cjqq0xpch5zjmmynliyr-hashed-password.root"
                    * users.users."root".password: null
                    * users.users."root".initialHashedPassword: ""
                    * users.users."root".initialPassword: null
evaluation warning: The user 'root' has multiple of the options
                    `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
                    & `hashedPasswordFile` set to a non-null value.

                    If multiple of these password options are set at the same time then a
                    specific order of precedence is followed, which can lead to surprising
                    results. The order of precedence differs depending on whether the
                    {option}`users.mutableUsers` option is set.

                    If the option {option}`users.mutableUsers` is
                    `true`, then the order of precedence is as shown
                    below, where values on the left are overridden by values on the right:
                    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`

                    The values of these options are:
                    * users.users."root".hashedPassword: null
                    * users.users."root".hashedPasswordFile: "/nix/store/1xv5dpbdgdy4cjqq0xpch5zjmmynliyr-hashed-password.root"
                    * users.users."root".password: null
                    * users.users."root".initialHashedPassword: ""
                    * users.users."root".initialPassword: null
/nix/store/kzlw2779xx51c8m5sgk6lkj5sk25r6d4-nixos-rebuild-linters
/nix/store/23r50vsbcknssn27l0p8f8pk1ckfj6ga-vm-test-run-nixos-rebuild-specialisations
/nix/store/xv1c0w4asms0j7s8dfwf4ixhblizslnx-vm-test-run-nixos-rebuild-store-path
/nix/store/0kb20a8xpxk2r4h5kyqf4vwyzv3p1g35-vm-test-run-nixos-rebuild-target-host
/nix/store/p9xsy9zlyrfvyhmfjc0b5k6yq09jqbdg-test-nixos-rebuild-repl
```
