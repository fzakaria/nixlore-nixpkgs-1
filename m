From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Thu, 15 May 2025 23:39:23 +0000
Message-ID: <407400.c2885280928@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#issuecomment-2885280928
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drawing Tablet page in System Settings is broken:
```
qrc:/kcm/kcm_tablet/main.qml:221 Type StylusTab unavailable
qrc:/kcm/kcm_tablet/StylusTab.qml:358 Type PressureCurve unavailable
qrc:/kcm/kcm_tablet/PressureCurve.qml:194 ".onActiveValueChanged" is not available due to component versioning.
```
