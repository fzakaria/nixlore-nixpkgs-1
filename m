From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel-undervolt
Date: Sun, 21 Apr 2024 02:49:14 +0000
Message-ID: <301938.c2067870028@nixpkgs.nixlore.dev>
In-Reply-To: <301938@nixpkgs.nixlore.dev>
References: <301938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301938#issuecomment-2067870028
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, i think it would make sense to patch it.
> 
> There should be a create script as well for the config right ? You just have to make sure that it does the right thing too.
> 
> If its seamless for the user for the config to be created and put in his home, then i think its the best behavior possible

Hey first of all, sorry for not answering nor doing this, to be honest I completely forgot about it.

Now that I am thinking, perhaps putting in a "global" directory over home or config of user since this is a "system" package?

Also the default config is automatically created so I don't need to worry about that.
