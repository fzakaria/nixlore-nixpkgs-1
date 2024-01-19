From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.cmp-tabby: init at 2023-11-21
Date: Fri, 19 Jan 2024 16:29:03 +0000
Message-ID: <281796.c1900724387@nixpkgs.nixlore.dev>
In-Reply-To: <281796@nixpkgs.nixlore.dev>
References: <281796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281796#issuecomment-1900724387
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it shouldn't require nvim-cmp ? It's useless without nvim-cmp anyway ? And this would have the advantage that enabling cmp-tabby is enough to get nvim-cmp. Problem is these plugins without proper setup dont work either so I am not sure. What do you think ?

I think including it wouldn't be a mistake. Indeed, this plugin is useless without `nvim-cmp`.
However, I think that this is not strictly a "dependency", so we should not bother adding it. Doing it this for cmp-tabby, would mean that we will have to do it for many more plugins.

Either ways are good to me.
