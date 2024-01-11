From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-docker: unbreak the runc symlink
Date: Thu, 11 Jan 2024 16:56:24 +0000
Message-ID: <280087.c1887576407@nixpkgs.nixlore.dev>
In-Reply-To: <280087@nixpkgs.nixlore.dev>
References: <280087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280087#issuecomment-1887576407
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI @jmbaur @SomeoneSerge I'm also trying to get this to work. Adjacent to #280184 I sent #278969 which still works with the `docker --gpus` approach and can generate CDIs but couldn't use the CDIs. I ran into some runc issues so maybe this patch fixes those issues. I'll try rebasing and seeing how things go.
