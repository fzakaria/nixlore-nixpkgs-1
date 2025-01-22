From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deluge: Country flags do not display in the WebUI or thin client
Date: Wed, 22 Jan 2025 03:03:55 +0000
Message-ID: <375721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375721
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In deluge there are flags for the country the peer is from based on there IP

### Steps to reproduce

- Run deluge with a WebUI or in thinclient mode. Not sure if standalone mode would also reproduce but I suspect it would
- Start a torrent with either seeds or peers connecting to you
- Select that torrent and go to the peers tab
- Look at the box to the left of the IPs, there should flags there for each peer

### Expected behaviour

Flags will appear for peers in deluge.

### Screenshots

![Image](https://github.com/user-attachments/assets/9c02f342-61bb-4093-94af-d8d4625ad550)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[silverdev2482@Router-Server:~]$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                         
 - system: `"x86_64-linux"`                                                                                                                                                                                        
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`                                                                                                                                         
 - multi-user?: `yes`                                                                                                                                                                                              
 - sandbox: `yes`                                                                                                                                                                                                  
 - version: `nix-env (Nix) 2.24.11`                                                                                                                                                                                
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source` 

### Notify maintainers

@peterhoeg 
@meithecatte 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375721
