From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.5.7 -> 0.5.8
Date: Tue, 21 May 2024 19:41:49 +0000
Message-ID: <313384.r2069489142@nixpkgs.nixlore.dev>
In-Reply-To: <313384@nixpkgs.nixlore.dev>
References: <313384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313384#pullrequestreview-2069489142
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app builds and run fine **unless** you go in the workspace tab of the settings where the app just become unusable. The problem doesn't seem to really be NixOS related. It just looks to happen cause of the code unsuccessfully trying to fetch fonts from Google fonts. I will see on the appflowy side of thing if a fix / a workaround is possible.

---

Result of `nixpkgs-review pr 313384` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- appflowy
