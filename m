From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wolfram-engine: cannot download resource functions
Date: Fri, 12 Jan 2024 06:43:16 +0000
Message-ID: <280439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280439
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Cannot download resource functions.

Maybe the package lacks a runtime dependency that it uses to access the internet?

### Steps To Reproduce
```shell
wolframscript -c 'ResourceFunction["HessianMatrix"]'
```
```

Extract::partw: Part 1 of CURLLink`CURLMultiHandleCreate[] does not exist.

Extract::partw: Part 1 of CURLLink`CURLHandleLoad[] does not exist.


StringForm::sfr: Item 2 requested in "Value `1` returned from `2` was not an integer." out of range; 1 items available.
Internal`CreateAsynchronousTask::id: Value $Failed[Extract[CURLLink`CURLMultiHandleCreate[], 1], Extract[CURLLink`CURLHandleLoad[], 1]] returned from `2` was not an integer.

Extract::partw: Part 1 of CURLLink`CURLMultiHandleCreate[] does not exist.
$Failed
```
### Expected behavior

``ResourceFunction[ResourceObject[<|Name -> HessianMatrix, ShortName -> HessianMatrix, UUID -> 18207d27-ef8a-4071-9ffa-33003cd9c945, ResourceType -> Function, Version -> 4.0.0, Description -> Compute the Hessian matrix of a function with respect to a list of variables, RepositoryLocation -> URL[https://www.wolframcloud.com/obj/resourcesystem/api/1.0], SymbolName -> FunctionRepository`$c29793a29c814c99924dee3325d2f593`HessianMatrix, FunctionLocation -> CloudObject[https://www.wolframcloud.com/obj/1db5a8d3-c545-4892-b6b0-fe71daf421a0]|>, ResourceSystemBase -> Automatic]]``

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@fedeinthemix

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2561.b0b2c5445c64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280439
