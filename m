From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Sun, 18 May 2025 15:14:55 +0000
Message-ID: <408307.r2849017573@nixpkgs.nixlore.dev>
In-Reply-To: <408307@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#pullrequestreview-2849017573
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if I set this?

```
i18n.extraLocaleSettings.LC_TIME = "de_DE.UTF-8";
i18n.localeCharsets.LC_TIME = "ISO-8859-15";
```

As far as I can tell it won't fail eval, but it will probably fail to apply properly at runtime.
