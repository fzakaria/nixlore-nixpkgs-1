From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: fix self inclusive src
Date: Tue, 30 Apr 2024 07:51:46 +0000
Message-ID: <307564.c2084624783@nixpkgs.nixlore.dev>
In-Reply-To: <307564@nixpkgs.nixlore.dev>
References: <307564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307564#issuecomment-2084624783
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the installer tests, somehow: https://hydra.nixos.org/build/258074134/nixlog/829

I don't really get why it's failing, but given this is just a cleanup change, I'm going to revert this and we can reland later.
