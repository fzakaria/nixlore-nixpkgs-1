From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: cannot set `hvac_mode` to get the value `"off"` in the configuration
Date: Sat, 09 Nov 2024 20:06:28 +0000
Message-ID: <354839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354839
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to set the key `hvac_mode` to the value `"off"` the value gets converted to `False` which does not work.
Adding more quotes does not help since nix will escape the inside quotes instead.
There should be a way to create the line `hvac_mode: "off"` in the yaml

### Steps To Reproduce
Steps to reproduce the behavior:
1. in home assistant config for an automation action, add `hvac_mode = "off";`
2. rebuild the configuration.yaml
3. configuration.yaml contains `False` instead of `"off"`

### Expected behavior
The configuration file contains `"off"`. Or there is a way to make it

### Screenshots
![image](https://github.com/user-attachments/assets/97991587-446b-4efe-87ee-288e4aa4202b)
![image](https://github.com/user-attachments/assets/fe9a90ab-f444-409a-915d-b4acbf440489)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354839
