From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel-undervolt
Date: Sat, 06 Apr 2024 08:50:59 +0000
Message-ID: <301938.c2041021015@nixpkgs.nixlore.dev>
In-Reply-To: <301938@nixpkgs.nixlore.dev>
References: <301938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301938#issuecomment-2041021015
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, looking at the [source code](https://github.com/kitsunyan/intel-undervolt/blob/master/config.c#L360C9-L360C20) I found out that this program checks if a configuration file is at /etc. Should I patch the file? To what location?

@aikooo7 I think that leaving it as-is is fine, a NixOS module can create the `/etc/intel-undervolt.conf` file later down the line.
