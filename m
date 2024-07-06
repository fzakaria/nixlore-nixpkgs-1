From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 18:03:21 +0000
Message-ID: <324452.c2211834726@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#issuecomment-2211834726
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I figured it out. `wrapQtAppsHook` needs to be `qt5.wrapQtAppsHook`
