From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: correct typos in descriptions
Date: Sat, 07 Dec 2024 10:10:53 +0000
Message-ID: <361818.rc1874390495@nixpkgs.nixlore.dev>
In-Reply-To: <361818.patch.9f0e5cf83f22@nixpkgs.nixlore.dev>
References: <361818@nixpkgs.nixlore.dev> <361818.patch.9f0e5cf83f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361818#discussion_r1874390495
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/update.py b/pkgs/data/fonts/nerd-fonts/update.py
> @@ -28,7 +28,7 @@ def fetchjson(url):
>  
>  def storejson(path, obj):
>      with open(path, "w", encoding="utf-8") as f:
> -        json.dump(obj, f, indent=2)
> +        json.dump(obj, f, indent=2, ensure_ascii = False)

```suggestion
        json.dump(obj, f, indent=2, ensure_ascii=False)
```
