From: "NordicAngel" <NordicAngel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland crashes on startup
Date: Fri, 12 Apr 2024 19:30:13 +0000
Message-ID: <301892.c2052408158@nixpkgs.nixlore.dev>
In-Reply-To: <301892@nixpkgs.nixlore.dev>
References: <301892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301892#issuecomment-2052408158
X-GitHub-Login: NordicAngel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem, i fixed it by allowing read/write/execute to `/user/share`
