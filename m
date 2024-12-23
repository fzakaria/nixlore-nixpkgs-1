From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.5.7 -> 0.6.0
Date: Mon, 23 Dec 2024 13:38:39 +0000
Message-ID: <363956.c2559728693@nixpkgs.nixlore.dev>
In-Reply-To: <363956@nixpkgs.nixlore.dev>
References: <363956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363956#issuecomment-2559728693
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
dx new project
   1.551s ERROR err=Other(Please check if the Git user / repository exists.

Caused by:
    could not read from remote repository; class=Net (12); code=Eof (-20)) 
```

which is likely this issue https://github.com/DioxusLabs/dioxus/issues/3319
