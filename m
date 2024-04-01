From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Mon, 01 Apr 2024 16:14:54 +0000
Message-ID: <300051.c2030078101@nixpkgs.nixlore.dev>
In-Reply-To: <300051@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#issuecomment-2030078101
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small observation: You might need to patch part of VDHCoApp code if it is built for darwin, this line specifically:

https://github.com/aclap-dev/vdhcoapp/blob/0b40d3e101c429fdae4e02ba1f593c2416b51eff/app/src/native-autoinstall.js#L34

Now, I only see `obb` as a package that contains it, but it is marked as broken. You could limit the platforms to only Linux for the moment.
