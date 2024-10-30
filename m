From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 07:46:51 +0000
Message-ID: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using ALVR + SteamVR on latest unstable will not work, and it will crash as soon as a headset is connected.
This is likely introduced here https://github.com/NixOS/nixpkgs/pull/341219 , and there is a fix here https://github.com/NixOS/nixpkgs/pull/351928 (this cannot be cherry picked, there are more things in staging-next that is required for this to work according to k900).
Running that PR has worked for me without any issues. 

It is also possible to run revision fb4afaa052082fe0d9f5a325047deb429e782bdf before the decimate of Steam.

There  is also another PR trying to "un-decimate" Steam here https://github.com/NixOS/nixpkgs/pull/352004 .

This issue can be closed once either https://github.com/NixOS/nixpkgs/pull/351928 or https://github.com/NixOS/nixpkgs/pull/352004 has been merged into unstable latest, and confirmed to be working in there.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Steam
2. Open ALVR
3. Preass Launch  SteamVR in  ALVR
4. Connect headset
5. Crash

### Expected behavior
That it works, and I can see  SteamVR in my headset.

This issue is made to move the discussion away from the PR here https://github.com/NixOS/nixpkgs/pull/308097

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352304
