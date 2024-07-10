From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: kup from kf5 to kf6
Date: Wed, 10 Jul 2024 12:33:10 +0000
Message-ID: <300048.c2220396732@nixpkgs.nixlore.dev>
In-Reply-To: <300048@nixpkgs.nixlore.dev>
References: <300048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300048#issuecomment-2220396732
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plasma-framework is libplasma now, kinit no longer exists. Don't just copy-paste the qt5 expression, start from scratch and see what it actually needs.
