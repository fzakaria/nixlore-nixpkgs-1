From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: move provisioning to separate systemd service
Date: Thu, 03 Jul 2025 07:42:07 +0000
Message-ID: <421902.c3031225855@nixpkgs.nixlore.dev>
In-Reply-To: <421902@nixpkgs.nixlore.dev>
References: <421902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421902#issuecomment-3031225855
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit that I don't understand why a separate service works when a post start script doesn't, but I think it would be a good idea to separate the two services in any case. So even better if it solves a problem for you.

We definitely have to add new tests that ensure the provisioning is restarted when kanidm is restarted, other than that I'd say the oneshot issue looks like a switch-to-configuration issue..
