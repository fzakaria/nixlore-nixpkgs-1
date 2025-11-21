From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtdeclarative
Date: Fri, 21 Nov 2025 11:01:11 +0000
Message-ID: <384761.c3562515353@nixpkgs.nixlore.dev>
In-Reply-To: <384761@nixpkgs.nixlore.dev>
References: <384761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384761#issuecomment-3562515353
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with c13c2c2bc2d1e34b9838671320a4bd0fa40a7648 which adds `"-DQT_QML_NO_CACHEGEN=TRUE"` produces the same hash on 2 machines for me, so this looks like an instance of #463706
