From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Sat, 31 May 2025 05:41:05 +0000
Message-ID: <410404.c2924378135@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2924378135
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that switching between different Firefoxes on the same profile can get glitchy, but usually after a couple tries once it starts launching it keeps working with the newer Firefox

Maybe opening the profile editor and trying to launch it through that might help fix it even if it isn't able to save anything, as I find that when I switch Firefox builds, my Firefox automatically starts opening the profile editor and fails to launch a few times before it starts working again:

```
$ /Applications/Firefox.app/Contents/MacOS/firefox -P
```
