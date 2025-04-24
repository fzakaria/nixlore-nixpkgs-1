From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: fix - disable auto update
Date: Thu, 24 Apr 2025 00:30:52 +0000
Message-ID: <401264.c2825846307@nixpkgs.nixlore.dev>
In-Reply-To: <401264@nixpkgs.nixlore.dev>
References: <401264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401264#issuecomment-2825846307
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update no longer triggers upon opening app or through usage, but if you open Setting/About it will trigger, as mentioned [here](https://github.com/NixOS/nixpkgs/issues/401086#issuecomment-2825843142). When this happens, a "restart to update" dialog will appear in the app, but this dialogue will go away when you restart the app. For the most past, you shouldn't need to open the About page, except to report a bug.
