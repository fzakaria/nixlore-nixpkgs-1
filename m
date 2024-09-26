From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ra-multiplex: 0.2.2 -> 0.2.5
Date: Thu, 26 Sep 2024 17:50:08 +0000
Message-ID: <344462.c2377585342@nixpkgs.nixlore.dev>
In-Reply-To: <344462@nixpkgs.nixlore.dev>
References: <344462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344462#issuecomment-2377585342
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A caveat is the user needs to do `pass_environment = ["PATH"]` if ra-multiplex is run by a service like systemd/launchd
