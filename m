From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-browser: package is not codesigned
Date: Sun, 20 Jul 2025 14:25:04 +0000
Message-ID: <396620.c3094567675@nixpkgs.nixlore.dev>
In-Reply-To: <396620@nixpkgs.nixlore.dev>
References: <396620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396620#issuecomment-3094567675
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly, when installing a program with Nix, you can't retain the code signature, so if you rely on that, AFAIK, you're out of luck :/

are you sure, @DontEatOreo? since all the package is doing is downloading a .dmg and unwrapping it, there shouldn't be any codesigning issues...when i open it macOS doesn't say "this app is damaged", and Apparency shows green for everything:

https://github.com/user-attachments/assets/4b054701-f9e5-471d-83fc-940793986071

https://github.com/user-attachments/assets/69de7e98-c99f-45c6-b9fc-e7bf238c58c1

---

@jaworek there's an option in enpass' settings to allow non-codesigned browsers:

https://github.com/user-attachments/assets/07cdf967-8f11-481e-9da2-1ed82ae3608c

https://github.com/user-attachments/assets/3c4d9cd7-83a6-4ff2-80a3-898e0b889f19

i'm not sure by which means they're detecting the "lack" of codesigning...you can probably take it up with their support, but that should allow it to work

(unsolicited advice: i've...never heard of this password manager, why are they asking for my email if everything is "offline"? wouldn't [keepassxc](https://keepassxc.org/) be a better option for the cloud-free use case? and then bitwarden/1password if that isn't a concern?)
