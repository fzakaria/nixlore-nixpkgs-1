From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: init at 2024-12-19
Date: Tue, 24 Dec 2024 15:18:40 +0000
Message-ID: <367786.c2561225709@nixpkgs.nixlore.dev>
In-Reply-To: <367786@nixpkgs.nixlore.dev>
References: <367786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367786#issuecomment-2561225709
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `fugit2.nvim` is available as a luarocks package. Shouldn't we add it this way ?
> 
> I did try to... but then remembered we hadn't updated the luarocks updater to support single plugin additions and the rockspec doesn't solve the library dependency, it just marks it as an external dependency. I also noticed that luarocks packages aren't getting the vim check hooks so I'm not liking it's current form and I will work on tweaking that.

Ok makes sense, I didn't have much more success.
