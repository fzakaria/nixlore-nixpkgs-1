From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Thu, 24 Oct 2024 20:49:40 +0000
Message-ID: <350715.c2436313504@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2436313504
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can bind mount your custom data dir to /var/lib/SERVICE.
