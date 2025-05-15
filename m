From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird: Calendar does not work
Date: Thu, 15 May 2025 09:01:59 +0000
Message-ID: <407300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407300
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`thunderbird -calendar` does not show the calendar. When opening the calendar by starting thunderbird, pressing F10 and choosing Events and Tasks -> Calendar, the calendar tab opens but no calendar is shown. See the screenshot below.

### Steps to reproduce

1. Run `thunderbird -calendar`
2. Observe that no calendar is shown.
3. Press F10 and choose Events and Tasks -> Calendar.
4. Observe that the calendar pane is almost empty.

### Expected behaviour

Calendar shows in step 2 above.

### Screenshots

`nixpkgs#thunderbird`:
![Image](https://github.com/user-attachments/assets/90d879ec-429b-4a94-8b89-bd327a6b9cab)
`nixpkgs#thunderbird-bin`:
![Image](https://github.com/user-attachments/assets/c21d60d7-697c-4633-bfa8-52797e8b8429)

### Relevant log output

```console
$ thunderbird --version
Mozilla Thunderbird 138.0

$ nix-shell -p thunderbird-bin --run "thunderbird --version"
Mozilla Thunderbird 138.0
```

### Additional context

`nix-shell -p thunderbird-bin --run "thunderbird -calendar"` works as expected.

The problem might be related to [Provider for Google Calendar](https://addons.thunderbird.net/en-US/thunderbird/addon/provider-for-google-calendar/) addon. The screenshot above shows only non-google calendars, but still doesn't show their content.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250513.3ded709`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - channels(wsh): `""`
 - nixpkgs: `/home/wsh/nix/nixpkgs`

### Notify maintainers

@lovesegfault @nbp @vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407300
