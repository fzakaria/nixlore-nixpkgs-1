From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: excessive log entries if using docker
Date: Thu, 22 Feb 2024 12:01:53 +0000
Message-ID: <290267.c1959307045@nixpkgs.nixlore.dev>
In-Reply-To: <290267@nixpkgs.nixlore.dev>
References: <290267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290267#issuecomment-1959307045
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the CRI used by docker is containerd, just like k3s uses containerd by default. So why do you need docker in the picture? 🤔
