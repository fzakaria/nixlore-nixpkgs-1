From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nexusmods-app-unfree
Date: Thu, 26 Jun 2025 06:12:09 +0000
Message-ID: <420121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420121
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

add nexusmods-app-unfree to your config and rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300844392

### Relevant log output
```console
nexusmods-app-unfree> Test Run Successful.
nexusmods-app-unfree> Total tests: 17
nexusmods-app-unfree>      Passed: 17
nexusmods-app-unfree>  Total time: 2.3451 Seconds
nexusmods-app-unfree> Test run for /build/NexusMods.App/tests/NexusMods.DataModel.SchemaVersions.Tests/bin/Release/net9.0/NexusMods.DataModel.SchemaVersions.Tests.dll (.NETCoreApp,Version=v9.0)
nexusmods-app-unfree> VSTest version 17.13.0 (x64)
nexusmods-app-unfree> 
nexusmods-app-unfree> Starting test execution, please wait...
nexusmods-app-unfree> A total of 1 test files matched the specified pattern.
nixos-help> building '/nix/store/48099zbjsn6yw6ld6mcfw8gf7qchwc4c-nixos-help.drv'
nexusmods-app-unfree> [xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
nixos-manual-html_fish-completions> building '/nix/store/xz95pq1r6fw06ld5zlfbp07f9cxqhgq4-nixos-manual-html_fish-completions.drv'
nixos-help> building '/nix/store/4c5ff04ci4pkqanpx0xpwm5gzsn7x9xn-nixos-help.drv'
nexusmods-app-unfree> [xUnit.net 00:00:00.06]   Discovering: NexusMods.DataModel.SchemaVersions.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.11]   Discovered:  NexusMods.DataModel.SchemaVersions.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.11]   Starting:    NexusMods.DataModel.SchemaVersions.Tests
nixos-help_fish-completions> building '/nix/store/rr086bhf2h80vk5n2lfrjhiz64zfhqv6-nixos-help_fish-completions.drv'
nexusmods-app-unfree> [xUnit.net 00:00:01.09]   Finished:    NexusMods.DataModel.SchemaVersions.Tests
nexusmods-app-unfree>   Passed NexusMods.DataModel.SchemaVersions.Tests.SchemaFailsafes.SchemaFingerprintHasntChanged [57 ms]
nexusmods-app-unfree>   Passed NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0007_AddSortOrderParentEntity.Test [207 ms]
nexusmods-app-unfree>   Passed NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0006_DirectDownload.Test [349 ms]
nexusmods-app-unfree>   Passed NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0005_MD5Hashes.NoMd5 [372 ms]
nexusmods-app-unfree> 
nexusmods-app-unfree> Test Run Successful.
nexusmods-app-unfree> Total tests: 4
nexusmods-app-unfree>      Passed: 4
nexusmods-app-unfree>  Total time: 1.4425 Seconds
nexusmods-app-unfree> Test run for /build/NexusMods.App/tests/NexusMods.Telemetry.Tests/bin/Release/net9.0/NexusMods.Telemetry.Tests.dll (.NETCoreApp,Version=v9.0)
nexusmods-app-unfree> VSTest version 17.13.0 (x64)
nexusmods-app-unfree> 
nexusmods-app-unfree> Starting test execution, please wait...
nexusmods-app-unfree> A total of 1 test files matched the specified pattern.
nexusmods-app-unfree> [xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
nexusmods-app-unfree> [xUnit.net 00:00:00.05]   Discovering: NexusMods.Telemetry.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.08]   Discovered:  NexusMods.Telemetry.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.08]   Starting:    NexusMods.Telemetry.Tests
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetCollectionUri(gameDomain: "stardewvalley", collectionSlug: "tckf0m", revisionNumber: null, expected: "https://www.nexusmods.com/games/stardewvalley/coll"···) [11 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetCollectionUri(gameDomain: "stardewvalley", collectionSlug: "tckf0m", revisionNumber: 80, expected: "https://www.nexusmods.com/games/stardewvalley/coll"···) [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetModUri(gameDomain: "stardewvalley", modId: 2400, expected: "https://www.nexusmods.com/stardewvalley/mods/2400") [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetCollectionBugsUri(gameDomain: "stardewvalley", collectionSlug: "tckf0m", revisionNumber: 80, expected: "https://www.nexusmods.com/games/stardewvalley/coll"···) [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetCollectionBugsUri(gameDomain: "stardewvalley", collectionSlug: "tckf0m", revisionNumber: null, expected: "https://www.nexusmods.com/games/stardewvalley/coll"···) [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetFileDownloadUri(gameDomain: "stardewvalley", modId: 2400, fileId: 128328, useNxmLink: True, expected: "https://www.nexusmods.com/stardewvalley/mods/2400?"···) [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetFileDownloadUri(gameDomain: "stardewvalley", modId: 2400, fileId: 128328, useNxmLink: False, expected: "https://www.nexusmods.com/stardewvalley/mods/2400?"···) [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetGameUri(gameDomain: "stardewvalley", expected: "https://www.nexusmods.com/games/stardewvalley") [< 1 ms]
nexusmods-app-unfree> [xUnit.net 00:00:00.25]   Finished:    NexusMods.Telemetry.Tests
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.NexusModsUrlBuilderTests.Test_GetProfileUri(userId: 6672467, expected: "https://www.nexusmods.com/users/6672467") [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.TrackingDataSenderTests.Test [83 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.TrackingDataSenderTests.Test_ParseAggregateException [< 1 ms]
nexusmods-app-unfree>   Passed NexusMods.Telemetry.Tests.TrackingDataSenderTests.Test_ParseSingleException [3 ms]
nexusmods-app-unfree> 
nexusmods-app-unfree> Test Run Successful.
nexusmods-app-unfree> Total tests: 12
nexusmods-app-unfree>      Passed: 12
nexusmods-app-unfree>  Total time: 0.5378 Seconds
nexusmods-app-unfree> Test run for /build/NexusMods.App/tests/Networking/NexusMods.Networking.Steam.Tests/bin/Release/net9.0/NexusMods.Networking.Steam.Tests.dll (.NETCoreApp,Version=v9.0)
nexusmods-app-unfree> VSTest version 17.13.0 (x64)
nexusmods-app-unfree> 
nexusmods-app-unfree> Starting test execution, please wait...
nexusmods-app-unfree> A total of 1 test files matched the specified pattern.
nexusmods-app-unfree> [xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
nexusmods-app-unfree> [xUnit.net 00:00:00.05]   Discovering: NexusMods.Networking.Steam.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.07]   Discovered:  NexusMods.Networking.Steam.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.07]   Starting:    NexusMods.Networking.Steam.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.14]     NexusMods.Networking.Steam.Tests.BasicApiTests.CanGetProductInfo [SKIP]
nexusmods-app-unfree> [xUnit.net 00:00:00.15]       Requires Human Interaction
nexusmods-app-unfree> [xUnit.net 00:00:00.15]   Finished:    NexusMods.Networking.Steam.Tests
nexusmods-app-unfree>   Skipped NexusMods.Networking.Steam.Tests.BasicApiTests.CanGetProductInfo [1 ms]
nexusmods-app-unfree> 
nexusmods-app-unfree> Test Run Successful.
nexusmods-app-unfree> Total tests: 1
nexusmods-app-unfree>     Skipped: 1
nexusmods-app-unfree>  Total time: 0.4606 Seconds
nexusmods-app-unfree> Test run for /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll (.NETCoreApp,Version=v9.0)
nexusmods-app-unfree> VSTest version 17.13.0 (x64)
nexusmods-app-unfree> 
nexusmods-app-unfree> Starting test execution, please wait...
nexusmods-app-unfree> A total of 1 test files matched the specified pattern.
nexusmods-app-unfree> [xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
nexusmods-app-unfree> [xUnit.net 00:00:00.05]   Discovering: NexusMods.Networking.GitHub.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.07]   Discovered:  NexusMods.Networking.GitHub.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.07]   Starting:    NexusMods.Networking.GitHub.Tests
nexusmods-app-unfree> [xUnit.net 00:00:00.13]   Finished:    NexusMods.Networking.GitHub.Tests
nexusmods-app-unfree> No test matches the given testcase filter `Category!=Disabled&FlakeyTest!=True&RequiresNetworking!=True&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0...` in /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll
nexusmods-app-unfree> 
error: builder for '/nix/store/bajpdyz15cf9brclvn07rd92i7pcrjqh-nexusmods-app-unfree-0.12.3.drv' failed with exit code 1;
       last 25 log lines:
       > [xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
       > [xUnit.net 00:00:00.05]   Discovering: NexusMods.Networking.Steam.Tests
       > [xUnit.net 00:00:00.07]   Discovered:  NexusMods.Networking.Steam.Tests
       > [xUnit.net 00:00:00.07]   Starting:    NexusMods.Networking.Steam.Tests
       > [xUnit.net 00:00:00.14]     NexusMods.Networking.Steam.Tests.BasicApiTests.CanGetProductInfo [SKIP]
       > [xUnit.net 00:00:00.15]       Requires Human Interaction
       > [xUnit.net 00:00:00.15]   Finished:    NexusMods.Networking.Steam.Tests
       >   Skipped NexusMods.Networking.Steam.Tests.BasicApiTests.CanGetProductInfo [1 ms]
       >
       > Test Run Successful.
       > Total tests: 1
       >     Skipped: 1
       >  Total time: 0.4606 Seconds
       > Test run for /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll (.NETCoreApp,Version=v9.0)
       > VSTest version 17.13.0 (x64)
       >
       > Starting test execution, please wait...
       > A total of 1 test files matched the specified pattern.
       > [xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
       > [xUnit.net 00:00:00.05]   Discovering: NexusMods.Networking.GitHub.Tests
       > [xUnit.net 00:00:00.07]   Discovered:  NexusMods.Networking.GitHub.Tests
       > [xUnit.net 00:00:00.07]   Starting:    NexusMods.Networking.GitHub.Tests
       > [xUnit.net 00:00:00.13]   Finished:    NexusMods.Networking.GitHub.Tests
       > No test matches the given testcase filter `Category!=Disabled&FlakeyTest!=True&RequiresNetworking!=True&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0...` in /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll
       >
       For full logs, run 'nix log /nix/store/bajpdyz15cf9brclvn07rd92i7pcrjqh-nexusmods-app-unfree-0.12.3.drv'.
error: 1 dependencies of derivation '/nix/store/yi9cx6salpgaz4cippvwfgkqd2vklvvm-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xq757bl99lkr0mdxyrgil6ny95qw6155-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/26mm0dd2mncpjpa2js34smq440aiq4md-nexusmods-app-unfree-0.12.3_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n7msnkxpy2d78ygp9kiqz8f14r9vng44-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mqb8x9wszfa4l4wqapb3pdsqgjly3vdq-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xj26bl41lc91r3ffxm0hfik8rmsiqs0r-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krww6ba7q6fp6lqlg2ppj056fwgcs78c-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rvww2zqcy9r6cmphlc1mspwi3hil6vpw-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhgnqcg71crnm2s5f348h0l54v47v8x1-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/45pvmlrr7kcvdy616pi66v4krclrm1zm-nixos-system-nixos-pc-25.11.20250624.30a61f0.drv' failed to build
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/sjsq7if64n2izwhghjxrjxgpq9yb9gwm-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250613.c3d8073`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250625-9a59106
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/soliprem/.config/nix/nix.conf:/home/soliprem/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/soliprem/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/soliprem/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/soliprem/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/soliprem/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lngnl5nhvznb17p0zrvln83xxh611wfq-lix-2.94.0-dev-pre20250625-9a59106/share`
 - nixpkgs: `/nix/store/sjsq7if64n2izwhghjxrjxgpq9yb9gwm-source`

### Notify maintainers

@l0b0  @MattSturgeon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420121
