From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcompris: add extra-cmake-modules
Date: Thu, 01 May 2025 04:04:55 +0000
Message-ID: <403206.c2844033786@nixpkgs.nixlore.dev>
In-Reply-To: <403206@nixpkgs.nixlore.dev>
References: <403206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403206#issuecomment-2844033786
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, this build correctly, but wont start:
```
isSupportedLocale: QList(qrc:/gcompris/src/core/LanguageList.qml: No such file or directory)
locale "system" not supported, defaulting to system
new locale:  "system"
switch locale to "system"
QQmlComponent: Component is not ready
```

That `LanguageList.qml` is not installed, and I can't find a `.qrc` in the sources.
