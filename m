From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Fri, 17 Jan 2025 12:25:46 +0000
Message-ID: <358795.c2598256501@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2598256501
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @reckenrode,

I tried that, but that doesn't work. Looks like `xcrun` in the dev shell is also getting added into `/usr/bin`.

```
which xcrun
/usr/bin/xcrun
```

I'll check on the issue where `xcodebuild`'s `stderr` being piped to `stdout` once [this](https://nixpkgs-tracker.ocfox.me/?pr=359721) is in `nixpkgs-unstable` (assuming it is an underlying issue from `xcrun` being called and not an inherent issue of `xcodebuild` itself).

I am giving up devshells / devenv for now, I'll come back to this in the future. Thanks for all the tips, suggestions, and recommendations @reckenrode, you have been amazingly helpful!!!!
