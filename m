From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/influxdb2: liveness check is broken when listening on 0.0.0.0 with port different from 8086
Date: Fri, 06 Jun 2025 21:41:59 +0000
Message-ID: <414261.c2950880190@nixpkgs.nixlore.dev>
In-Reply-To: <414261@nixpkgs.nixlore.dev>
References: <414261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414261#issuecomment-2950880190
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`http://0.0.0.0:80` is, in fact, a valid url. But yes, I like the idea of providing an user customizable option.
