From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openstack-rs: init at 0.10.0
Date: Tue, 25 Mar 2025 01:09:58 +0000
Message-ID: <391649.c2749780303@nixpkgs.nixlore.dev>
In-Reply-To: <391649@nixpkgs.nixlore.dev>
References: <391649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391649#issuecomment-2749780303
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is essentially a re-implementation of [python-openstackclient](https://github.com/openstack/python-openstackclient) (which doesn't have a TUI) in Rust, I think most would consider the `osc` to be the main program and `ostui` a nice-to-have add on to that. (Similar to kubectl vs k9s)
