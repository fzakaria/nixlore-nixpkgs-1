From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Tue, 22 Jul 2025 11:28:15 +0000
Message-ID: <424306.c3102318050@nixpkgs.nixlore.dev>
In-Reply-To: <424306@nixpkgs.nixlore.dev>
References: <424306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424306#issuecomment-3102318050
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

What is your OS ?
Because i think is issue from darwin. : 
look at https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-753538892
Also check you hash is not OK.

```
koburimin = {
      version = "6.1a";
      url = "https://okoneya.jp/font/GenEiKoburiMin_v6.1.zip";
      hash = "sha256-tbUSxev+1BmQnM4rHsnUByJgK7xIXmT164rjBA/2hBI=";
    };
```

Best Regards
