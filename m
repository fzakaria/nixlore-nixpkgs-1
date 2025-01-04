From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.papis-nvim: init at 2024-10-30
Date: Sat, 04 Jan 2025 12:16:06 +0000
Message-ID: <370745.c2571271208@nixpkgs.nixlore.dev>
In-Reply-To: <370745@nixpkgs.nixlore.dev>
References: <370745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370745#issuecomment-2571271208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> suggestion: both these plugins are luarocks packages, with CI workflows to publish releases to luarocks.org.
> I'd suggest adding them to the luarocks package set.

I agree, but last time that we (with @khaneliman) tried to do it, we struggled because the script doesn't allow to add single packages and running it is crashing. Maybe I'm missing something but adding lua packages looks quite hard currently.
