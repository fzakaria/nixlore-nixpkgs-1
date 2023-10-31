From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion blocking upgrade on boot.swraid.mdadmConf setting to config value.
Date: Tue, 31 Oct 2023 22:42:37 +0000
Message-ID: <264669.c1788134264@nixpkgs.nixlore.dev>
In-Reply-To: <264669@nixpkgs.nixlore.dev>
References: <264669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264669#issuecomment-1788134264
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is just wrong, you can't put the contents of /etc/mdadm.conf into /etc/mdadm.conf. Infrec is a given if you try.
