From: "ConorHK" <ConorHK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: docbook-sgml
Date: Wed, 30 Apr 2025 18:21:56 +0000
Message-ID: <403122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403122
X-GitHub-Login: ConorHK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build the package without ISOEnts.zip cached. The URL is dead.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
wget http://www.oasis-open.org/cover/ISOEnts.zip
--2025-04-30 14:45:26--  http://www.oasis-open.org/cover/ISOEnts.zip
Resolving www.oasis-open.org (www.oasis-open.org)... 172.99.100.168
Connecting to www.oasis-open.org (www.oasis-open.org)|172.99.100.168|:80... connected.
HTTP request sent, awaiting response... 301 Moved Permanently
Could not parse Strict-Transport-Security header
Location: https://www.oasis-open.org/cover/ISOEnts.zip [following]
--2025-04-30 14:45:28--  https://www.oasis-open.org/cover/ISOEnts.zip
Connecting to www.oasis-open.org (www.oasis-open.org)|172.99.100.168|:443... connected.
HTTP request sent, awaiting response... 301 Moved Permanently
Could not parse Strict-Transport-Security header
Location: http://xml.coverpages.org/ISOEnts.zip [following]
--2025-04-30 14:45:31--  http://xml.coverpages.org/ISOEnts.zip
Resolving xml.coverpages.org (xml.coverpages.org)... 104.130.124.14
Connecting to xml.coverpages.org (xml.coverpages.org)|104.130.124.14|:80... failed: No route to host.
```

### Additional context

Can't verify hydra status as hydra.nixos.org is currently returning a 403.

I have recreated the issue on nix standalone and nixos installs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-34-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/l5nfp8cha5vz02g0962194yhnjyz4946-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/403122
