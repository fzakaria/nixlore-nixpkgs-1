From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootspec: do not render initrd secrets needlessly
Date: Mon, 08 Jan 2024 05:17:04 +0000
Message-ID: <278609.c1880397467@nixpkgs.nixlore.dev>
In-Reply-To: <278609@nixpkgs.nixlore.dev>
References: <278609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278609#issuecomment-1880397467
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, unfortunately, the code before was not honoring bootspec "optional" field of `initrdSecrets`, so now that we are producing bootspec without initrd secrets, all previous code of the systemd boot builder is failing.
> 
> I'm not sure if there's a way to forward fix previous commits as it's generational-based.

Is there a workaround ? eg edit bootspec_json manually ? ( i have no idea what bootspec_json is  :smile:  )
