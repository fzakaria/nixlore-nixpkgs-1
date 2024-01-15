From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: relax django-taggit dependency
Date: Mon, 15 Jan 2024 15:13:47 +0000
Message-ID: <275356.c1892357331@nixpkgs.nixlore.dev>
In-Reply-To: <275356@nixpkgs.nixlore.dev>
References: <275356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275356#issuecomment-1892357331
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see, the build of `python311Packages.wagtail-localize` still fails with
```
       > ERROR Missing dependencies:
       >        Wagtail>=4.1
       >        Willow[heif]<1.7,>=1.6.2
       >        Wagtail>=4.1
       >        django-taggit<5.0,>=2.0
```
