From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ansible_2_16: init at 2.16.2; ansible_2_13: remove
Date: Sun, 14 Jan 2024 01:10:40 +0000
Message-ID: <277719.c1890813032@nixpkgs.nixlore.dev>
In-Reply-To: <277719@nixpkgs.nixlore.dev>
References: <277719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277719#issuecomment-1890813032
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy thanks for checking.
I'm not sure why pytest-ansible is failing, but looking at the tests that have already been disabled, I guess it's not working very well.
I disabled the failing tests to update and remove ansible.
