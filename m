From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-jwt: unbreak build
Date: Mon, 27 May 2024 13:43:07 +0000
Message-ID: <314863.c2133515701@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863#issuecomment-2133515701
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how lua packaging works.

Same  :sweat_smile: 

> I tried adding `lua-resty-hmac-ffi,,,,,,` to `luarocks-packages.csv` but the update script said it can't find a rockspec file.

How did you get `luarocks-packages-updater` to run?  Even giving it my personal access token, I was being rate-limited, and I couldn't figure out a way to make it only generate the new derivation.

> [...] The generated package fails to build with
> 
> ```
> [...]
> Error: File not found: ./lua-resty-hmac-ffi-0.06-1.rockspec
> ```

I can try to have a look in a short while
