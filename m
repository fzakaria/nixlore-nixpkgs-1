From: "devraza" <devraza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scrutiny tries to start before influxdb has started
Date: Sun, 09 Jun 2024 16:39:47 +0000
Message-ID: <317017.c2156692044@nixpkgs.nixlore.dev>
In-Reply-To: <317017@nixpkgs.nixlore.dev>
References: <317017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317017#issuecomment-2156692044
X-GitHub-Login: devraza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be possible to use the `After` directive to have Scrutiny start *after* InfluxDB?
