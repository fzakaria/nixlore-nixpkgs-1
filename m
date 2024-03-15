From: "drownbes" <drownbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut 24.02.29 from unstable cannot start
Date: Fri, 15 Mar 2024 21:07:32 +0000
Message-ID: <296172.c2000440941@nixpkgs.nixlore.dev>
In-Reply-To: <296172@nixpkgs.nixlore.dev>
References: <296172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296172#issuecomment-2000440941
X-GitHub-Login: drownbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woffs found it. It seems that it's just a missing qtwayland dependency. Works now.  Anyway strange message from qt
