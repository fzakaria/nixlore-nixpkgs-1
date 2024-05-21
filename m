From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start yubioath-flutter
Date: Tue, 21 May 2024 04:17:27 +0000
Message-ID: <313292.c2121707645@nixpkgs.nixlore.dev>
In-Reply-To: <313292@nixpkgs.nixlore.dev>
References: <313292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313292#issuecomment-2121707645
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/311815
Temporary fix: adding `flutter = prev.flutter319` to overlay.
