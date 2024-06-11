From: "Antiarchitect" <Antiarchitect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After 24.05 upgrade Google chrome and electron based apps loose microphone after some time
Date: Tue, 11 Jun 2024 15:47:36 +0000
Message-ID: <319095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319095
X-GitHub-Login: Antiarchitect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I don't know how to debug this properly. I've noticed that after NixOS upgrade to 24.05 my microphone gets lost in google chrome (noticed using Jitsi) and in WebCord - electron based app after some time (several hours) the app is open. App restart helps in both cases.
So the mic is built-in mic in Logitech C505 HD Webcam Pro. I'm using Pipewire and Pavucontrol for volume control, but when the mic is out in the app it definetly works according to the Pavucontrol built-in input level indicator.

### Expected behavior
Mic stays on in the app disregarding of how much time does it run.

### Screenshots
TODO

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319095
