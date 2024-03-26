From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgcc
Date: Tue, 26 Mar 2024 16:18:47 +0000
Message-ID: <299240.c2020878021@nixpkgs.nixlore.dev>
In-Reply-To: <299240@nixpkgs.nixlore.dev>
References: <299240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299240#issuecomment-2020878021
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`binutils` originally was what was failing. Turns out this time `xgcc` failed first.
