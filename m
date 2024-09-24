From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Iosevka: missing all fonts besides sans-serif version
Date: Tue, 24 Sep 2024 09:01:44 +0000
Message-ID: <344082.c2370689456@nixpkgs.nixlore.dev>
In-Reply-To: <344082@nixpkgs.nixlore.dev>
References: <344082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344082#issuecomment-2370689456
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is by design for the `iosevka` package. It is intended for use with a private build plan, and will just build the default configuration when one is not supplied.
