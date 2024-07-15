From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Mon, 15 Jul 2024 01:04:36 +0000
Message-ID: <325673.c2227558874@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2227558874
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source code from the error stack is [here](https://github.com/miguelgrinberg/python-engineio/blob/main/src/engineio/payload.py#L44)

And there is a related issue [here](https://github.com/miguelgrinberg/python-engineio/issues/142),  maybe we need to report this to the upstream open-webui
