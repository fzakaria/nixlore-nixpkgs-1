From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut 24.02.29 from unstable cannot start
Date: Wed, 17 Apr 2024 14:52:31 +0000
Message-ID: <296172.c2061451397@nixpkgs.nixlore.dev>
In-Reply-To: <296172@nixpkgs.nixlore.dev>
References: <296172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296172#issuecomment-2061451397
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @woffs found it. It seems that it's just a missing qtwayland dependency. Works now. Anyway strange message from qt

could you provide a pull request to fix wayland support for shotcut? just adding qtwayland? (I have no wayland here.)
