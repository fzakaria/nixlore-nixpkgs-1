From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 14 May 2024 07:48:51 +0000
Message-ID: <310474.c2109510002@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2109510002
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 如果找不到可靠的来源，唯一的选择可能是使用类似的东西，并要求用户自己提供.deb文件，前提是他们可以可靠地做到这一点。但是_，也许_防火墙是由于缺少一个普通的浏览器外观的用户代理？我们可能不得不欺骗主机 Web 服务器，让他们认为我们只是一个试图安装他们的软件😅的无害用户
> 
> I tried to add many headers to curl. It failed. 😅 However, wget works properly. Are there any ways to download file via wget? Let's try 'requireFile'

🤔 为什么wget可以curl不行呢？不会真是user agent的问题
