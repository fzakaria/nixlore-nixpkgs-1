From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ec2-data: /etc/ssh owned by "755"
Date: Fri, 11 Oct 2024 14:31:00 +0000
Message-ID: <347672.c2407541353@nixpkgs.nixlore.dev>
In-Reply-To: <347672@nixpkgs.nixlore.dev>
References: <347672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347672#issuecomment-2407541353
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Authentication refused: bad ownership or modes for directory /etc/ssh

Quoting the sshd log message in case anyone else is looking for why they locked themselves out of their boxes
