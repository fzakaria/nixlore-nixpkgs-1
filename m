From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rquickshare: "Cannot create EGL context: invalid display"
Date: Mon, 23 Dec 2024 17:47:55 +0000
Message-ID: <350315.c2560092075@nixpkgs.nixlore.dev>
In-Reply-To: <350315@nixpkgs.nixlore.dev>
References: <350315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350315#issuecomment-2560092075
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working if we download the legacy flavor of the app, and it's set as the official fix upstream, so there's actually something to do here: https://github.com/NixOS/nixpkgs/pull/367605
