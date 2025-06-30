From: "initialencounter" <initialencounter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier-gui: init at 2.3.0
Date: Mon, 30 Jun 2025 04:02:42 +0000
Message-ID: <413257.c3017699853@nixpkgs.nixlore.dev>
In-Reply-To: <413257@nixpkgs.nixlore.dev>
References: <413257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413257#issuecomment-3017699853
X-GitHub-Login: initialencounter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The program is asking for my sudo password the moment it starts. Is this to be expected? If so, why?

Yeah, This is the expected behavior.

beacuse easytier requires elevated permissions (sudo) to:
- create virtual network interfaces (e.g., TUN/TAP devices) 
- modify system routing tables (to direct traffic through the VPN tunnel).
