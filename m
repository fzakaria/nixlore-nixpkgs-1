From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot sign in to proton-pass application
Date: Sun, 10 Nov 2024 23:41:14 +0000
Message-ID: <355095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355095
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On the date of this post, shortly after the system tray icon fix update made its way to the unstable repo, suddenly I cannot sign in to proton-pass application. It shows an error with the message “your session could not be resumed”.

I've signed out, and attempted to sign back in with no luck. It does accept my password and even my 2FA code, but once past that prompt, it fails to sign in and provides the error I mentioned above.

There was a new version update prompt earlier today in the app when I was able to sign in shortly after the system tray icon fix. This could potentially be the reason for the sign in error. Perhaps an upgrade to the new version is required?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Sign in to proton-pass unstable nixpkg.
2. Observe the error.

### Expected behavior
It should sign in as usual.

### Screenshots
![image](https://github.com/user-attachments/assets/6ce9d8c3-22d7-4bc3-8987-3e34349182a9)

### Additional context
A new version is available.

### Notify maintainers
@luftmensch-luftmensch 
@massix 
@SebTM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355095
