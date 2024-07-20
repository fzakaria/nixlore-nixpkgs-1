From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_dotnetPackages.Nuget_6.6.1.2_=E2=86=92_6.10.1?=
Date: Sat, 20 Jul 2024 13:50:24 +0000
Message-ID: <328666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328666
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: dotnetPackages.Nuget
- Latest released version: 6.10.1

- Current version on the unstable channel: 6.6.1.2
- Current version on the stable/release channel: 6.6.1.2

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

https://github.com/NuGet/NuGet.Client has [6.12.0.32](https://github.com/NuGet/NuGet.Client/releases/tag/6.12.0.32).

When trying to update I get:
```
❯ nuget update -self
Checking for updates from https://api.nuget.org/v3/index.json [https://api.nuget.org/v3/index.json].
  GET https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/index.json
  OK https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/index.json 139ms
  GET https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/page/1.0.11220.26/4.4.2.json
  GET https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/page/4.4.3/6.7.0.json
  GET https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/page/6.7.1/6.10.1.json
  OK https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/page/1.0.11220.26/4.4.2.json 133ms
  OK https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/page/6.7.1/6.10.1.json 197ms
  OK https://api.nuget.org/v3/registration5-gz-semver2/nuget.commandline/page/4.4.3/6.7.0.json 203ms
Currently running NuGet.exe 6.6.1.
Updating NuGet.exe to 6.10.1.
  GET https://api.nuget.org/v3-flatcontainer/nuget.commandline/6.10.1/nuget.commandline.6.10.1.nupkg
  OK https://api.nuget.org/v3-flatcontainer/nuget.commandline/6.10.1/nuget.commandline.6.10.1.nupkg 43ms
Installed NuGet.CommandLine 6.10.1 from https://api.nuget.org/v3/index.json with content hash W4IgyBOYkqobpQk/EbQoBFgwQ+cezRv1h8tJjk6FvbU/7s3UO21ja0JWnhviuPn46fMQFJaeIxK/2Otx7fIjow==.
Read-only file system
```
**Notify maintainers**

@mdarocha

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328666
