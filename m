From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: luaPackages.lua-resty-openidc
Date: Sun, 19 May 2024 02:46:17 +0000
Message-ID: <291995.c2119077696@nixpkgs.nixlore.dev>
In-Reply-To: <291995@nixpkgs.nixlore.dev>
References: <291995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291995#issuecomment-2119077696
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thank you for reminding me about this. I had put an inline package definition for lua-resty-session 3.10 in my config, but it seems that in the meantime `lua-resty-jwt`, another dependency of `lua-resty-openidc`, has *also* broken, which I had not noticed until now and haven't debugged yet
