From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] openbb-terminal: init at 3.2.4
Date: Fri, 15 Dec 2023 19:02:31 +0000
Message-ID: <274139.c1858357315@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139#issuecomment-1858357315
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer thanks for the testing! Turns out it was only passing for me because I had the config set through other means. After removing the existing config I was able to replicate what you were facing and have included a patch to resolve this on nixos, will send upstream soon.
