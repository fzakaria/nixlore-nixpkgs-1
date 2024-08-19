From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot sign in to Bitwarden-Desktop stable.
Date: Mon, 19 Aug 2024 18:31:29 +0000
Message-ID: <335879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335879
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When signing in to the Bitwarden, I am met with the following `Error: Failed to decode access token: JWT must have 3 parts`. I have KDE wallet turned off, and my NixOS and nixpkgs channel are both set to stable.

I also have another nix machine that runs NixOS and nixpkgs on unstable and this bug does not occur despite having KDE wallet turned off there as well.

Bug is potentially tied to https://github.com/bitwarden/clients/issues/8651

### Steps To Reproduce
Steps to reproduce the behavior:
1. Turn off KDE wallet
2. Sign in to Bitwarden-desktop stable.

### Expected behavior
Should sign in without issue despite KDE wallet being disabled.

### Screenshots
![image](https://github.com/user-attachments/assets/6c44ffc3-0827-4341-a05a-532ab3229a0c)

### Additional context
A package update would be great, as my understanding is this was fixed in an update by Bitwarden devs.

### Notify maintainers
@amarshall 

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335879
