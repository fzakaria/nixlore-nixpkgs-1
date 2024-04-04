From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Thu, 04 Apr 2024 06:23:45 +0000
Message-ID: <301204.r1978752581@nixpkgs.nixlore.dev>
In-Reply-To: <301204@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#pullrequestreview-1978752581
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot, works perfectly fine!

```
❯ result/bin/vale ls-vars
Variable         | Description                                                         | Value
VALE_CONFIG_PATH | Override the default search process by specifying a .vale.ini file. | ✗
VALE_STYLES_PATH | Specify the location of the default StylesPath.                     | /nix/store/a27m06an8ydx9mzjsgxw7qhn1kwsxb06-vale-with-styles-3.3.1/share/vale/styles/
```

Just some nits.
