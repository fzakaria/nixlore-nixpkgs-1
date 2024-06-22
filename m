From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter323` does not actually provide the beta version
Date: Sat, 22 Jun 2024 17:30:14 +0000
Message-ID: <321798.c2184117941@nixpkgs.nixlore.dev>
In-Reply-To: <321798@nixpkgs.nixlore.dev>
References: <321798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321798#issuecomment-2184117941
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `nix shell nixpkgs#flutter323`, then I get the expected flutter version:

```
❯ flutter --version
Flutter 3.23.0-0.1.pre • channel beta • https://github.com/flutter/flutter.git
Framework • revision nixpkgs000 () • 1970-01-01 00:00:00
Engine • revision bb10c54666
Tools • Dart 3.5.0-180.3.beta • DevTools 2.36.0
```

However, when using `nix develop` together with `flutter323` or `flutter319` in my project's flake, the wrong flutter version is shown.
