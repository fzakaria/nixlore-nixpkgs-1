From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] phoc: 0.31.0 -> 0.35.0
Date: Fri, 02 Feb 2024 12:29:55 +0000
Message-ID: <285487.r1859133458@nixpkgs.nixlore.dev>
In-Reply-To: <285487@nixpkgs.nixlore.dev>
References: <285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285487#pullrequestreview-1859133458
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see this PR bringing phosh up-to-date, thanks!

Mostly LGTM, with one pending comment.

In addition to Nix style/tests, I checked that the domain `phosh.mobi` is trusted. See the Phosh developer referring to this: https://social.librem.one/@agx/111715442120363159

From `nixosTests.phosh` :

  Screenshots from `nixosTests.phosh`
![01lockinfo](https://github.com/NixOS/nixpkgs/assets/61303/7f7e4aac-7ea2-4b52-8d50-d21b36478ea1)
![02unlock](https://github.com/NixOS/nixpkgs/assets/61303/b4de97e9-212d-40b4-9b56-860258596f7b)
![03launcher](https://github.com/NixOS/nixpkgs/assets/61303/e48837dd-6d44-429f-ada4-6d4fd1563de4)
![04osk](https://github.com/NixOS/nixpkgs/assets/61303/c1aea977-12f6-4748-a308-f526aa3e072e)
