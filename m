From: "QF0xB" <QF0xB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: {pipewire,alsa-ucm-conf}: UCM profiles don't get loaded nor detected
Date: Tue, 18 Mar 2025 11:49:12 +0000
Message-ID: <390939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390939
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When updating to  #7b73ac5f5a08743fb72c0f474fe13c7acdc4e632 the UCM recognition and application is not working anymore. When rolling back to #8ed2c5f96192addbf8e83dff1080df7ba2c15ca9 the System works as expected.

### Steps to reproduce

- Install pipewire with alsa support.
- Update to #7b73ac5f5a08743fb72c0f474fe13c7acdc4e632 or beyond.
- Replug your UCM acknowledged device (a GoXLR Mini in my case).
- View the logs and notice device is not registered.

### Expected behaviour

Device is getting acknowledged and registered with the UCM rule. 

### Screenshots

I uploaded one log of the working edition and one of the nonworking to compare. Logs are too long to insert into the log output further down.

### Relevant log output

```console

```

### Additional context

[nonworking-log.txt](https://github.com/user-attachments/files/19317895/nonworking-log.txt)
[working-log.txt](https://github.com/user-attachments/files/19317896/working-log.txt)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250310.7b73ac5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/q2vsi5rvgnk8127l3ir706g29gninj7n-source`

### Notify maintainers

@Kranzes @K900 @roastiek 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390939
