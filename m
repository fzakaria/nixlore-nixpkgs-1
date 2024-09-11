From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Wed, 11 Sep 2024 21:00:05 +0000
Message-ID: <341146.c2344692356@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#issuecomment-2344692356
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ~Might just roll back sqlite too~ sqlite is only referenced in the plugin names file but, I am getting those test errors on darwin.. Although, I'm not bumping plenary anymore and those are being triggered for rebuild and failing... should I just disable those tests on darwin or does it require more investigation?
> 
> `sqlite` fails are expected. It crashes as soon as you try to build more than one simultaneously.

Thanks, that makes me feel better...
