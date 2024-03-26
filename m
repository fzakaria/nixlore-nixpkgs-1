From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: Make kbrequest.target configurable
Date: Tue, 26 Mar 2024 23:52:31 +0000
Message-ID: <299310.c2021668527@nixpkgs.nixlore.dev>
In-Reply-To: <299310@nixpkgs.nixlore.dev>
References: <299310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299310#issuecomment-2021668527
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I disagree with the current default (see also https://github.com/systemd/systemd/issues/6451, and how any other systemd distribution has handled this so far), I will adjust the default back.

I think there's discussion to be had around this default, but it shall happen at a later time.
