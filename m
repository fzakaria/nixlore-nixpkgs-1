From: "BrainBacon" <BrainBacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nexusmods-app-unfree
Date: Fri, 27 Jun 2025 20:47:02 +0000
Message-ID: <420121.c3014315417@nixpkgs.nixlore.dev>
In-Reply-To: <420121@nixpkgs.nixlore.dev>
References: <420121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420121#issuecomment-3014315417
X-GitHub-Login: BrainBacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon FWIW I just ran into this on my local machine trying to install the package for the first time. The full log also ends with
```
No test matches the given testcase filter `Category!=Disabled&FlakeyTest!=True&RequiresNetworking!=True&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0...` in /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll
```
