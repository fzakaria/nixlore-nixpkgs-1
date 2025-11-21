From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Fri, 21 Nov 2025 16:33:59 +0000
Message-ID: <404663.c3563798789@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3563798789
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building from source is a priority. Thankfully almost all of the dependencies are packaged (except mountiso).

That isn't strictly speaking true. Grub and wimboot are patched (and they seem to have forked efitools?). So, the versions in nixpkgs aren't guaranteed to work. All this is apparent from their [gitlab](https://gitlab.com/MultiOS-USB).
