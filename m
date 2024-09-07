From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 02:46:31 +0000
Message-ID: <331150.c2335011537@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335011537
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem here is that the users are supposed to start modding a game in the App with the game folder(s) in a clean state.
> If the App data is versioned, a user will have a non-clean game after an update, Because files from the previous version will be in the game folder. The App will see this, and assume they are part of the base game; then the user will be in a not-so-good situation.

Ah I see. That issue still applies to users wiping their nexusmods.app config/state on an update though...



> we're talking about a time period of around 2 months, or 3 version releases roughly. Given how close that is, I doubt such a short term stopgap measure is likely to be approved by those higher up (it's not up to me in this case).

Agreed. I think _something_ should be done, but whatever it is should be a quick/easy stopgap.

---

Next best thing I can think of, to at least make users somewhat aware of why the app has crashed, would be to print\* some trouble shooting text whenever the app crashes. Something like:
> If NexusMods.App has recently been updated, it is likely your existing config is incompatable. Please restore all modded games to their vanilla state and clear your NexusMods.App config using `uninstall-app`.

\* Or better, show a dialogue window, if that's even possible after a crash?
