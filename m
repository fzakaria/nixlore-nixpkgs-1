From: "Arroquw" <Arroquw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start: [glfw error 65542]: EGL: Failed to get EGL display: Success
Date: Mon, 26 Feb 2024 15:58:06 +0000
Message-ID: <290847.c1964493007@nixpkgs.nixlore.dev>
In-Reply-To: <290847@nixpkgs.nixlore.dev>
References: <290847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290847#issuecomment-1964493007
X-GitHub-Login: Arroquw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this happens if you update your NixOS config without updating home manager. After updating both it is working fine for me.
