From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker socket location in /run/user?
Date: Thu, 18 Jul 2024 00:16:25 +0000
Message-ID: <265419.c2234858932@nixpkgs.nixlore.dev>
In-Reply-To: <265419@nixpkgs.nixlore.dev>
References: <265419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265419#issuecomment-2234858932
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accessing via root works fine when `virtualisation.docker.rootless.setSocketVariable = false;` so setting that is also an option
